package xiaozhi.modules.security.dto;

import java.io.Serializable;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * Login Form
 */
@Data
@Schema(description = "Login Form")
public class LoginDTO implements Serializable {

    @Schema(description = "phone number")
    @NotBlank(message = "{sysuser.username.require}")
    private String username;

    @Schema(description = "password")
    @NotBlank(message = "{sysuser.password.require}")
    private String password;

    @Schema(description = "Verification Code")
    @NotBlank(message = "{sysuser.captcha.require}")
    private String captcha;

    @Schema(description = "Mobile phone verification code")
    private String mobileCaptcha;

    @Schema(description = "Unique identifier")
    @NotBlank(message = "{sysuser.uuid.require}")
    private String captchaId;

}