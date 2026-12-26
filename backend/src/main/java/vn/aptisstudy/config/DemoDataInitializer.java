package vn.aptisstudy.config;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import vn.aptisstudy.auth.Role;
import vn.aptisstudy.auth.RoleRepository;
import vn.aptisstudy.auth.User;
import vn.aptisstudy.auth.UserRepository;

import java.util.Set;

@Component
public class DemoDataInitializer implements ApplicationRunner {
    private static final Logger log = LoggerFactory.getLogger(DemoDataInitializer.class);

    private final AppProperties properties;
    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    public DemoDataInitializer(AppProperties properties,
                               UserRepository userRepository,
                               RoleRepository roleRepository,
                               PasswordEncoder passwordEncoder) {
        this.properties = properties;
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (!properties.getSeed().isDemoEnabled()) {
            return;
        }
        Role learnerRole = roleRepository.findByCode("LEARNER").orElseThrow();
        Role adminRole = roleRepository.findByCode("ADMIN").orElseThrow();

        String adminPass = properties.getSeed().getAdminPassword();
        String learnerPass = properties.getSeed().getLearnerPassword();
        if (adminPass == null || adminPass.isBlank() || learnerPass == null || learnerPass.isBlank()) {
            log.warn("Demo seed enabled but seed passwords are empty; skipping demo account creation.");
            return;
        }

        createUserIfMissing("admin@aptisstudy.local", "Quản trị viên (Admin)", adminPass, "B2", Set.of(adminRole, learnerRole));
        createUserIfMissing("lananh@aptisstudy.local", "Lan Anh", learnerPass, "B1", Set.of(learnerRole));
        createUserIfMissing("minh@aptisstudy.local", "Tâm", learnerPass, "B1", Set.of(learnerRole));
        createUserIfMissing("hung@aptisstudy.local", "Hùng Trần", learnerPass, "B2", Set.of(learnerRole));
        createUserIfMissing("thao@aptisstudy.local", "Thảo Lê", learnerPass, "B1", Set.of(learnerRole));
        createUserIfMissing("nam@aptisstudy.local", "Nam Phạm", learnerPass, "B2", Set.of(learnerRole));
        createUserIfMissing("linh@aptisstudy.local", "Linh Võ", learnerPass, "B1", Set.of(learnerRole));
    }

    private void createUserIfMissing(String email, String fullName, String rawPassword, String level, Set<Role> roles) {
        if (userRepository.existsByEmailIgnoreCase(email)) {
            return;
        }
        User user = new User();
        user.setEmail(email);
        user.setFullName(fullName);
        user.setPasswordHash(passwordEncoder.encode(rawPassword));
        user.setTargetLevel(level);
        user.setActive(true);
        user.setRoles(roles);
        userRepository.save(user);
        log.info("Initialized demo account: {}", email);
    }
}
