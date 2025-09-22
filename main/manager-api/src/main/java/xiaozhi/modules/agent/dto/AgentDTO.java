package xiaozhi.modules.agent.dto;

import java.util.Date;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

/**
 * Agent data transfer object
 * Used to pass agent-related data between service and controller layers
 */
@Data
@Schema(description = "Agent object")
public class AgentDTO {
    @Schema(description = "Agent code", example = "AGT_1234567890")
    private String id;

    @Schema(description = "Agent name", example = "客服助手")
    private String agentName;

    @Schema(description = "TTS model name", example = "tts_model_01")
    private String ttsModelName;

    @Schema(description = "TTS voice name", example = "voice_01")
    private String ttsVoiceName;

    @Schema(description = "LLM model name", example = "llm_model_01")
    private String llmModelName;

    @Schema(description = "VLLM model name", example = "vllm_model_01")
    private String vllmModelName;

    @Schema(description = "Memory model ID", example = "mem_model_01")
    private String memModelId;

    @Schema(description = "Role setting parameters", example = "You are a professional customer service assistant who answers user questions and provides assistance")
    private String systemPrompt;

    @Schema(description = "Summary memory", example = "Build a growable dynamic memory network to retain key information in a limited space while intelligently maintaining the information evolution trajectory\n" +
            "Summarize the important information of the user from the conversation record, so as to provide a more personalized service in the future", required = false)
    private String summaryMemory;

    @Schema(description = "Last connected time", example = "2024-03-20 10:00:00")
    private Date lastConnectedAt;

    @Schema(description = "Device count", example = "10")
    private Integer deviceCount;
}