package xiaozhi.modules.sys.dto;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Min;
import lombok.Data;

/**
 * 管理员分页用户的参数DTO
 * 
 * @author zjy
 * @since 2025-3-21
 */
@Data
@Schema(description = "Admin page user parameter DTO")
public class AdminPageUserDTO {

    @Schema(description = "Mobile number")
    private String mobile;

    @Schema(description = "Page number")
    @Min(value = 0, message = "{sort.number}")
    private String page;

    @Schema(description = "Display column number")
    @Min(value = 0, message = "{sort.number}")
    private String limit;
}
