-- VOSK ASR Model Provider
delete from `ai_model_provider` where id = 'SYSTEM_ASR_VoskASR';
INSERT INTO `ai_model_provider` (`id`, `model_type`, `provider_code`, `name`, `fields`, `sort`, `creator`, `create_date`, `updater`, `update_date`) VALUES
('SYSTEM_ASR_VoskASR', 'ASR', 'vosk', 'VOSK Offline Speech Recognition', '[{"key": "model_path", "type": "string", "label": "Model Path"}, {"key": "output_dir", "type": "string", "label": "Output Directory"}]', 11, 1, NOW(), 1, NOW());

-- VOSK ASR Model Configuration
delete from `ai_model_config` where id = 'ASR_VoskASR';
INSERT INTO `ai_model_config` VALUES ('ASR_VoskASR', 'ASR', 'VoskASR', 'VOSK Offline Speech Recognition', 0, 1, '{\"type\": \"vosk\", \"model_path\": \"\", \"output_dir\": \"tmp/\"}', NULL, NULL, 11, NULL, NULL, NULL, NULL);

-- Update VOSK ASR Configuration Description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://alphacephei.com/vosk/',
`remark` = 'VOSK ASR Configuration Instructions:
1. VOSK is an offline speech recognition library that supports multiple languages
2. Need to download model files first: https://alphacephei.com/vosk/models
3. For Chinese models, recommend using vosk-model-small-cn-0.22 or vosk-model-cn-0.22
4. Runs completely offline, no network connection required
5. Output files saved in tmp/ directory
Usage Steps:
1. Visit https://alphacephei.com/vosk/models to download Chinese models
2. Extract model files to models/vosk/ folder in project directory
3. Specify correct model path in configuration
4. Note: VOSK Chinese model output has no punctuation, words are separated by spaces
' WHERE `id` = 'ASR_VoskASR';