package xiaozhi.modules.model.dto;

import java.io.Serial;

import cn.hutool.json.JSONObject;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Data
@Schema(description = "Model provider/supplier")
public class ModelConfigBodyDTO {

    @Serial
    private static final long serialVersionUID = 1L;

    // @Schema(description = "模型类型(Memory/ASR/VAD/LLM/TTS)")
    // private String modelType;
    //
    @Schema(description = "Model encoding (such as AliLLM, DoubaoTTS)")
    private String modelCode;

    @Schema(description = "Model name")
    private String modelName;

    @Schema(description = "Is it configured by default (0 for no, 1 for yes)")
    private Integer isDefault;

    @Schema(description = "Is it enabled")
    private Integer isEnabled;

    @Schema(description = "Model configuration(JSON format)")
    private JSONObject configJson;

    @Schema(description = "Official document link")
    private String docLink;

    @Schema(description = "Remark")
    private String remark;

    @Schema(description = "Sort")
    private Integer sort;
}
