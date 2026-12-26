package vn.aptisstudy.auth;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.common.ApiException;
import vn.aptisstudy.common.AuditService;
import vn.aptisstudy.config.JwtService;

import java.time.Instant;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class AuthService {
    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final AuditService auditService;

    public AuthService(UserRepository userRepository,
                       RoleRepository roleRepository,
                       PasswordEncoder passwordEncoder,
                       JwtService jwtService,
                       AuditService auditService) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
        this.auditService = auditService;
    }

    public AuthDtos.LoginResponse login(AuthDtos.LoginRequest request) {
        User user = userRepository.findByEmailIgnoreCase(request.email().trim())
                .orElseThrow(() -> ApiException.unauthorized("Email hoặc mật khẩu không đúng."));
        if (!user.isActive()) {
            throw ApiException.forbidden("Tài khoản đã bị khóa. Vui lòng liên hệ quản trị viên.");
        }
        if (!passwordEncoder.matches(request.password(), user.getPasswordHash())) {
            throw ApiException.unauthorized("Email hoặc mật khẩu không đúng.");
        }
        String token = jwtService.generateToken(user);
        auditService.record(user.getId(), "LOGIN", "USER", String.valueOf(user.getId()), null);
        return new AuthDtos.LoginResponse(token, "Bearer", toProfile(user));
    }

    public AuthDtos.UserProfileDto getProfile(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy người dùng."));
        return toProfile(user);
    }

    @Transactional
    public AuthDtos.UserProfileDto updateAiConsent(Long userId, boolean accepted) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy người dùng."));
        user.setAiConsentAccepted(accepted);
        user.setAiConsentAcceptedAt(accepted ? Instant.now() : null);
        user.setUpdatedAt(Instant.now());
        userRepository.save(user);
        auditService.record(userId, accepted ? "AI_CONSENT_ACCEPTED" : "AI_CONSENT_REVOKED", "USER", String.valueOf(userId), null);
        return toProfile(user);
    }

    public List<AuthDtos.UserProfileDto> listAllUsers() {
        return userRepository.findAll().stream().map(this::toProfile).toList();
    }

    @Transactional
    public AuthDtos.UserProfileDto createUserByAdmin(Long adminId, AuthDtos.CreateUserRequest req) {
        String email = req.email().trim().toLowerCase();
        if (userRepository.existsByEmailIgnoreCase(email)) {
            throw ApiException.conflict("EMAIL_EXISTS", "Email đã tồn tại trong hệ thống.");
        }
        Role learnerRole = roleRepository.findByCode("LEARNER").orElseThrow();
        Set<Role> roles = new HashSet<>();
        roles.add(learnerRole);
        if (req.admin()) {
            roles.add(roleRepository.findByCode("ADMIN").orElseThrow());
        }
        User user = new User();
        user.setEmail(email);
        user.setFullName(req.fullName().trim());
        user.setPasswordHash(passwordEncoder.encode(req.password()));
        user.setTargetLevel(req.targetLevel() != null && !req.targetLevel().isBlank() ? req.targetLevel() : "B1");
        user.setActive(true);
        user.setRoles(roles);
        User saved = userRepository.save(user);
        auditService.record(adminId, "ADMIN_CREATE_USER", "USER", String.valueOf(saved.getId()), null);
        return toProfile(saved);
    }

    @Transactional
    public AuthDtos.UserProfileDto toggleActive(Long adminId, Long targetUserId, boolean active) {
        User user = userRepository.findById(targetUserId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy tài khoản."));
        user.setActive(active);
        user.setUpdatedAt(Instant.now());
        userRepository.save(user);
        auditService.record(adminId, active ? "ADMIN_ACTIVATE_USER" : "ADMIN_DEACTIVATE_USER", "USER", String.valueOf(targetUserId), null);
        return toProfile(user);
    }

    @Transactional
    public void resetPassword(Long adminId, Long targetUserId, String newPassword) {
        User user = userRepository.findById(targetUserId)
                .orElseThrow(() -> ApiException.notFound("Không tìm thấy tài khoản."));
        user.setPasswordHash(passwordEncoder.encode(newPassword));
        user.setUpdatedAt(Instant.now());
        userRepository.save(user);
        auditService.record(adminId, "ADMIN_RESET_PASSWORD", "USER", String.valueOf(targetUserId), null);
    }

    public AuthDtos.UserProfileDto toProfile(User user) {
        return new AuthDtos.UserProfileDto(
                user.getId(),
                user.getEmail(),
                user.getFullName(),
                user.getTargetLevel(),
                user.isActive(),
                user.isAiConsentAccepted(),
                user.getAiConsentAcceptedAt(),
                user.getRoles().stream().map(Role::getCode).collect(Collectors.toSet())
        );
    }
}
