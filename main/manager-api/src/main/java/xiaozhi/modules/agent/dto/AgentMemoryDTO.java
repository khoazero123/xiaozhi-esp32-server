package xiaozhi.modules.agent.dto;

import java.io.Serializable;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

/**
 * Agent memory update DTO
 */
@Data
@Schema(description = "Agent memory update object")
public class AgentMemoryDTO implements Serializable {
    private static final long serialVersionUID = 1L;

    @Schema(description = "Summary memory", example = "Build a growable dynamic memory network to retain key information in a limited space while intelligently maintaining the information evolution trajectory\n" +
            "Summarize the important information of the user from the conversation record, so as to provide a more personalized service in the future", required = false)
    private String summaryMemory;
}