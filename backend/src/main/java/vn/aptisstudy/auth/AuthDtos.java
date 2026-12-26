package vn.aptisstudy.auth;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

import java.time.Instant;
import java.util.Set;

public final class AuthDtos {
    private AuthDtos() {}

    public record LoginRequest(
            @NotBlank(message = "Email không được để trống")
            @Email(message = "Email không hợp lệ")
            String email,
            @NotBlank(message = "Mật khẩu không được để trống")
            String password
    ) {}

    public record LoginResponse(
            String accessToken,
            String tokenType,
            UserProfileDto user
    ) {}

    public record UserProfileDto(
            Long id,
            String email,
            String fullName,
            String targetLevel,
            boolean active,
            boolean aiConsentAccepted,
            Instant aiConsentAcceptedAt,
            Set<String> roles
    ) {}

    public record UpdateConsentRequest(
            boolean accepted
    ) {}

    public record CreateUserRequest(
            @NotBlank(message = "Email không được để trống")
            @Email(message = "Email không hợp lệ")
            String email,
            @NotBlank(message = "Họ tên không được để trống")
            String fullName,
            @NotBlank(message = "Mật khẩu không được để trống")
            @Size(min = 8, message = "Mật khẩu tối thiểu 8 ký tự")
            String password,
            String targetLevel,
            boolean admin
    ) {}

    public record ResetPasswordRequest(
            @NotBlank(message = "Mật khẩu mới không được để trống")
            @Size(min = 8, message = "Mật khẩu tối thiểu 8 ký tự")
            String newPassword
    ) {}
}
