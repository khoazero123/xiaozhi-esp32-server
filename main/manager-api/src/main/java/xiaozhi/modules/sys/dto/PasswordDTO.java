package xiaozhi.modules.sys.dto;

import java.io.Serializable;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * 修改密码
 */
@Data
@Schema(description = "Modify password")
public class PasswordDTO implements Serializable {

    @Schema(description = "Original password")
    @NotBlank(message = "{sysuser.password.require}")
    private String password;

    @Schema(description = "New password")
    @NotBlank(message = "{sysuser.password.require}")
    private String newPassword;

}