-- Add FunASR service speech recognition model provider and configuration
DELETE FROM `ai_model_provider` WHERE `id` = 'SYSTEM_ASR_FunASRServer';
INSERT INTO `ai_model_provider` (`id`, `model_type`, `provider_code`, `name`, `fields`, `sort`, `creator`, `create_date`, `updater`, `update_date`) VALUES
('SYSTEM_ASR_FunASRServer', 'ASR', 'fun_server', 'FunASR Service Speech Recognition', '[{"key":"host","label":"Service Address","type":"string"},{"key":"port","label":"Port Number","type":"number"}]', 4, 1, NOW(), 1, NOW());

DELETE FROM `ai_model_config` WHERE `id` = 'ASR_FunASRServer';
INSERT INTO `ai_model_config` VALUES ('ASR_FunASRServer', 'ASR', 'FunASRServer', 'FunASR Service Speech Recognition', 0, 1, '{\"type\": \"fun_server\", \"host\": \"127.0.0.1\", \"port\": 10096}', NULL, NULL, 5, NULL, NULL, NULL, NULL);

-- Modify ai_model_config table remark field type to TEXT
ALTER TABLE `ai_model_config` MODIFY COLUMN `remark` TEXT COMMENT 'Remarks'; 

-- Update ASR model configuration documentation
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/modelscope/FunASR/blob/main/runtime/docs/SDK_advanced_guide_online_zh.md',
`remark` = 'Deploy FunASR independently using FunASR API service, only requires five commands:
First command: mkdir -p ./funasr-runtime-resources/models
Second command: sudo docker run -d -p 10096:10095 --privileged=true -v $PWD/funasr-runtime-resources/models:/workspace/models registry.cn-hangzhou.aliyuncs.com/funasr_repo/funasr:funasr-runtime-sdk-online-cpu-0.1.12
After the previous command executes, you will enter the container, continue with the third command: cd FunASR/runtime
Do not exit the container, continue executing the fourth command in the container: nohup bash run_server_2pass.sh --download-model-dir /workspace/models --vad-dir damo/speech_fsmn_vad_zh-cn-16k-common-onnx --model-dir damo/speech_paraformer-large-vad-punc_asr_nat-zh-cn-16k-common-vocab8404-onnx  --online-model-dir damo/speech_paraformer-large_asr_nat-zh-cn-16k-common-vocab8404-online-onnx  --punc-dir damo/punc_ct-transformer_zh-cn-common-vad_realtime-vocab272727-onnx --lm-dir damo/speech_ngram_lm_zh-cn-ai-wesp-fst --itn-dir thuduj12/fst_itn_zh --hotword /workspace/models/hotwords.txt > log.txt 2>&1 &
After the previous command executes, you will enter the container, continue with the fifth command: tail -f log.txt
After executing the fifth command, you will see the model download logs, and you can connect and use it after the download is complete
The above uses CPU inference. If you have GPU, refer to: https://github.com/modelscope/FunASR/blob/main/runtime/docs/SDK_advanced_guide_online_zh.md' WHERE `id` = 'ASR_FunASRServer';

-- Update FunASR local model configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/modelscope/FunASR',
`remark` = 'FunASR local model configuration description:
1. Need to download model files to xiaozhi-server/models/SenseVoiceSmall directory
2. Supports Chinese, Japanese, Korean, and Cantonese speech recognition
3. Local inference, no network connection required
4. Files to be recognized are saved in tmp/ directory' WHERE `id` = 'ASR_FunASR';

-- Update SherpaASR configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/k2-fsa/sherpa-onnx',
`remark` = 'SherpaASR configuration description:
1. Automatically download model files to models/sherpa-onnx-sense-voice-zh-en-ja-ko-yue-2024-07-17 directory at runtime
2. Supports Chinese, English, Japanese, Korean, Cantonese and other languages
3. Local inference, no network connection required
4. Output files saved in tmp/ directory' WHERE `id` = 'ASR_SherpaASR';

-- Update Doubao ASR configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/speech/app',
`remark` = 'Doubao ASR configuration description:
1. Need to create an application in Volcano Engine console and obtain appid and access_token
2. Supports Chinese speech recognition
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://console.volcengine.com/speech/app
2. Create new application
3. Obtain appid and access_token
4. Fill in configuration file' WHERE `id` = 'ASR_DoubaoASR';

-- Update Tencent ASR configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.cloud.tencent.com/cam/capi',
`remark` = 'Tencent ASR configuration description:
1. Need to create an application in Tencent Cloud console and obtain appid, secret_id and secret_key
2. Supports Chinese speech recognition
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://console.cloud.tencent.com/cam/capi to get keys
2. Visit https://console.cloud.tencent.com/asr/resourcebundle to claim free resources
3. Obtain appid, secret_id and secret_key
4. Fill in configuration file' WHERE `id` = 'ASR_TencentASR';

-- Update TTS model configuration description
-- EdgeTTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/rany2/edge-tts',
`remark` = 'EdgeTTSconfiguration description:
1. Uses Microsoft Edge TTS service
2. Supports multiple languages and voices
3. Free to use, no registration required
4. Network connection required
5. Output files saved in tmp/ directory' WHERE `id` = 'TTS_EdgeTTS';

-- Doubao TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/speech/service/8',
`remark` = 'Doubao TTS configuration description:
1. Visit https://console.volcengine.com/speech/service/8
2. Need to create application in Volcano Engine console and obtain appid and access_token
3. Volcano Engine voice service requires payment, starting price is 30 yuan for 100 concurrent connections. Free version only has 2 concurrent connections and often reports TTS errors
4. After purchasing service and free voice tones, you may need to wait about 30 minutes before use.
5. Fill in configuration file' WHERE `id` = 'TTS_DoubaoTTS';

-- SiliconFlow TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://cloud.siliconflow.cn/account/ak',
`remark` = 'SiliconFlow TTS configuration description:
1. Visit https://cloud.siliconflow.cn/account/ak
2. Register and obtain API key
3. Fill in configuration file' WHERE `id` = 'TTS_CosyVoiceSiliconflow';

-- Coze Chinese TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://www.coze.cn/open/oauth/pats',
`remark` = 'Coze Chinese TTS configuration description:
1. Visit https://www.coze.cn/open/oauth/pats
2. Obtain personal token
3. Fill in configuration file' WHERE `id` = 'TTS_CozeCnTTS';

-- FishSpeech configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/fishaudio/fish-speech',
`remark` = 'FishSpeechconfiguration description:
1. Requires local deployment ofFishSpeechservice
2. Supports custom voices
3. Local inference, no network connection required
4. Output files saved in tmp/ directory
5. Run service example command:python -m tools.api_server --listen 0.0.0.0:8080 --llama-checkpoint-path "checkpoints/fish-speech-1.5" --decoder-checkpoint-path "checkpoints/fish-speech-1.5/firefly-gan-vq-fsq-8x1024-21hz-generator.pth" --decoder-config-name firefly_gan_vq --compile' WHERE `id` = 'TTS_FishSpeech';

-- GPT-SoVITS V2 configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/RVC-Boss/GPT-SoVITS',
`remark` = 'GPT-SoVITS V2configuration description:
1. Requires local deployment ofGPT-SoVITSservice
2. Supports custom voice cloning
3. Local inference, no network connection required
4. Output files saved in tmp/ directory
Deployment steps:
1. Run service example command:python api_v2.py -a 127.0.0.1 -p 9880 -c GPT_SoVITS/configs/demo.yaml' WHERE `id` = 'TTS_GPT_SOVITS_V2';

-- GPT-SoVITS V3 configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/RVC-Boss/GPT-SoVITS',
`remark` = 'GPT-SoVITS V3configuration description:
1. Requires local deployment ofGPT-SoVITS V3service
2. Supports custom voice cloning
3. Local inference, no network connection required
4. Output files saved in tmp/ directory' WHERE `id` = 'TTS_GPT_SOVITS_V3';

-- MiniMax TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://platform.minimaxi.com/',
`remark` = 'MiniMax TTS configuration description:
1. Need to create account on MiniMax platform and top up
2. Supports multiple voices, current configuration uses female-shaonv
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://platform.minimaxi.com/ register account
2. Visit https://platform.minimaxi.com/user-center/payment/balance top up
3. Visit https://platform.minimaxi.com/user-center/basic-information Obtaingroup_id
4. Visit https://platform.minimaxi.com/user-center/basic-information/interface-key Obtainapi_key
5. Fill in configuration file' WHERE `id` = 'TTS_MinimaxTTS';

-- Alibaba Cloud TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://nls-portal.console.aliyun.com/',
`remark` = 'Alibaba Cloud TTS configuration description:
1. Need to activate intelligent speech interaction service on Alibaba Cloud platform
2. Supports multiple voices, current configuration uses xiaoyun
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://nls-portal.console.aliyun.com/ activate service
2. Visit https://nls-portal.console.aliyun.com/applist Obtainappkey
3. Visit https://nls-portal.console.aliyun.com/overview Obtaintoken
4. Fill in configuration file
Note: token is temporary and valid for 24 hours, for long-term use need to configure access_key_id and access_key_secret' WHERE `id` = 'TTS_AliyunTTS';

-- Tencent TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.cloud.tencent.com/cam/capi',
`remark` = 'Tencent TTS configuration description:
1. Need to activate intelligent speech interaction service on Tencent Cloud platform
2. Supports multiple voices, current configuration uses 101001
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://console.cloud.tencent.com/cam/capi to obtain keys
2. Visit https://console.cloud.tencent.com/tts/resourcebundle claim free resources
3. Create new application
4. Obtain appid, secret_id and secret_key
5. Fill in configuration file' WHERE `id` = 'TTS_TencentTTS';

-- 302AI TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://dash.302.ai/',
`remark` = '302AI TTS configuration description:
1. Need to create account on 302 platform and obtain API key
2. Supports multiple voices, current configuration uses Wanwan Xiaohe voice
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://dash.302.ai/ register account
2. Visit https://dash.302.ai/apis/list to obtain API key
3. Fill in configuration file
Price: $35/million characters' WHERE `id` = 'TTS_TTS302AI';

-- Gizwits Cloud TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://agentrouter.gizwitsapi.com/panel/token',
`remark` = 'Gizwits Cloud TTS configuration description:
1. Need to obtain API key from Gizwits Cloud platform
2. Supports multiple voices, current configuration uses Wanwan Xiaohe voice
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://agentrouter.gizwitsapi.com/panel/token to obtain API key
2. Fill in configuration file
Note: First 10,000 registered users will receive 5 yuan experience credit' WHERE `id` = 'TTS_GizwitsTTS';

-- ACGN TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://acgn.ttson.cn/',
`remark` = 'ACGN TTS configuration description:
1. Need to purchase token on ttson platform
2. Supports multiple character voices, current configuration uses character ID: 1695
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://acgn.ttson.cn/ to view character list
2. Visit www.ttson.cn to purchase token
3. Fill in configuration file
Please submit development-related questions to the QQ on the website' WHERE `id` = 'TTS_ACGNTTS';

-- OpenAI TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://platform.openai.com/api-keys',
`remark` = 'OpenAI TTS configuration description:
1. Need to obtain API key from OpenAI platform
2. Supports multiple voices, current configuration uses onyx
3. Network connection required
4. Output files saved in tmp/ directory
Application steps:
1. Visit https://platform.openai.com/api-keys to obtain API key
2. Fill in configuration file
Note: Domestic users need to use proxy to visit' WHERE `id` = 'TTS_OpenAITTS';

-- Custom TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'Custom TTS configuration description:
1. Supports custom TTS interface service
2. Uses GET request method
3. Network connection required
4. Output files saved in tmp/ directory
configuration description:
1. Configure request parameters in params
2. Configure request headers in headers
3. Set return audio format' WHERE `id` = 'TTS_CustomTTS';

-- Volcano Engine Edge Large Model Gateway TTS configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/vei/aigateway/',
`remark` = 'Volcano Engine Edge Large Model Gateway TTS configuration description:
1. Visit https://console.volcengine.com/vei/aigateway/
2. Create gateway access key, search and select Doubao-Speech Synthesis
3. If you need to use LLM, also select Doubao-pro-32k-functioncall
4. Visit https://console.volcengine.com/vei/aigateway/tokens-list obtain key
5. Fill in configuration file
Voice list reference:https://www.volcengine.com/docs/6561/1257544' WHERE `id` = 'TTS_VolcesAiGatewayTTS';

-- Update LLM model configuration description
-- ChatGLM configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://bigmodel.cn/usercenter/proj-mgmt/apikeys',
`remark` = 'ChatGLM configuration description:
1. Visit https://bigmodel.cn/usercenter/proj-mgmt/apikeys
2. Register and obtain API key
3. Fill in configuration file' WHERE `id` = 'LLM_ChatGLMLLM';

-- Ollama configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://ollama.com/',
`remark` = 'Ollama configuration description:
1. InstallOllamaservice
2. Run command:ollama pull qwen2.5
3. Ensure service is running onhttp://localhost:11434' WHERE `id` = 'LLM_OllamaLLM';

-- Tongyi Qianwen configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://bailian.console.aliyun.com/?apiKey=1#/api-key',
`remark` = 'Tongyi Qianwen configuration description:
1. Visit https://bailian.console.aliyun.com/?apiKey=1#/api-key
2. obtain API key
3. Fill in configuration file，current configuration usesqwen-turbomodel
4. Supports custom parameters:temperature=0.7, max_tokens=500, top_p=1, top_k=50' WHERE `id` = 'LLM_AliLLM';

-- Tongyi Bailian configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://bailian.console.aliyun.com/?apiKey=1#/api-key',
`remark` = 'Tongyi Bailian configuration description:
1. Visit https://bailian.console.aliyun.com/?apiKey=1#/api-key
2. obtain app_id and api_key
3. Fill in configuration file' WHERE `id` = 'LLM_AliAppLLM';

-- Doubao Large Model configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/ark/region:ark+cn-beijing/openManagement',
`remark` = 'Doubao Large Model configuration description:
1. Visit https://console.volcengine.com/ark/region:ark+cn-beijing/openManagement
2. activateDoubao-1.5-proservice
3. Visit https://console.volcengine.com/ark/region:ark+cn-beijing/apiKey obtain API key
4. Fill in configuration file
5. Currently recommend usingdoubao-1-5-pro-32k-250115
Note:has free quota of 500000 tokens' WHERE `id` = 'LLM_DoubaoLLM';

-- DeepSeekconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://platform.deepseek.com/',
`remark` = 'DeepSeekconfiguration description:
1. Visit https://platform.deepseek.com/
2. Register and obtain API key
3. Fill in configuration file' WHERE `id` = 'LLM_DeepSeekLLM';

-- Difyconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://cloud.dify.ai/',
`remark` = 'Difyconfiguration description:
1. Visit https://cloud.dify.ai/
2. Register and obtain API key
3. Fill in configuration file
4. Supports multiple conversation modes:workflows/run, chat-messages, completion-messages
5. Platform-set role definitions will be invalid，Need to set in Dify console
Note:Recommend using locally deployed Dify interface, some domestic regions may have limited access to public cloud interfaces' WHERE `id` = 'LLM_DifyLLM';

-- Geminiconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://aistudio.google.com/apikey',
`remark` = 'Geminiconfiguration description:
1. Uses GoogleGemini APIservice
2. current configuration usesgemini-2.0-flashmodel
3. Network connection required
4. Supports proxy configuration
Application steps:
1. Visit https://aistudio.google.com/apikey
2. Create API key
3. Fill in configuration file
Note:If used within China, please comply with the "Interim Measures for the Management of Generative Artificial Intelligence Services"' WHERE `id` = 'LLM_GeminiLLM';

-- Cozeconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://www.coze.cn/open/oauth/pats',
`remark` = 'Cozeconfiguration description:
1. Uses Coze platform service
2. Requires bot_id, user_id and personal token
3. Network connection required
Application steps:
1. Visit https://www.coze.cn/open/oauth/pats
2. Obtain personal token
3. Manually calculate bot_id and user_id
4. Fill in configuration file' WHERE `id` = 'LLM_CozeLLM';

-- LM Studioconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://lmstudio.ai/',
`remark` = 'LM Studioconfiguration description:
1. Uses locally deployedLM Studioservice
2. current configuration usesdeepseek-r1-distill-llama-8b@q4_k_mmodel
3. Local inference, no network connection required
4. Need to download in advancemodel
Deployment steps:
1. InstallLM Studio
2. Download from communitymodel
3. Ensure service is running on http://localhost:1234/v1' WHERE `id` = 'LLM_LMStudioLLM';

-- FastGPTconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://cloud.tryfastgpt.ai/account/apikey',
`remark` = 'FastGPTconfiguration description:
1. Uses FastGPT platform service
2. Network connection required
3. prompt in configuration file is invalid，Need to set in FastGPT console
4. Supports custom variables
Application steps:
1. Visit https://cloud.tryfastgpt.ai/account/apikey
2. obtain API key
3. Fill in configuration file' WHERE `id` = 'LLM_FastgptLLM';

-- Xinferenceconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/xorbitsai/inference',
`remark` = 'Xinferenceconfiguration description:
1. Uses locally deployedXinferenceservice
2. current configuration usesqwen2.5:72b-AWQmodel
3. Local inference, no network connection required
4. Need to start correspondingmodel
Deployment steps:
1. InstallXinference
2. Start service and loadmodel
3. Ensure service is running on http://localhost:9997' WHERE `id` = 'LLM_XinferenceLLM';

-- Xinference Small modelconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/xorbitsai/inference',
`remark` = 'Xinference Small modelconfiguration description:
1. Uses locally deployedXinferenceservice
2. current configuration usesqwen2.5:3b-AWQmodel
3. Local inference, no network connection required
4. Used for intent recognition
Deployment steps:
1. InstallXinference
2. Start service and loadmodel
3. Ensure service is running on http://localhost:9997' WHERE `id` = 'LLM_XinferenceSmallLLM';

-- Volcano Engine Edge Large Model Gateway LLM configuration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/vei/aigateway/',
`remark` = 'Volcano Engine Edge Large Model Gateway LLM configuration description:
1. Uses Volcano Engine Edge Large Model Gateway service
2. Requires gateway access key
3. Network connection required
4. Supports function_call functionality
Application steps:
1. Visit https://console.volcengine.com/vei/aigateway/
2. Create gateway access key，search and select Doubao-pro-32k-functioncall
3. If you need to use speech synthesis, also select Doubao-Speech Synthesis
4. Visit https://console.volcengine.com/vei/aigateway/tokens-list obtain key
5. Fill in configuration file' WHERE `id` = 'LLM_VolcesAiGatewayLLM';

-- Update Memory model configuration description
-- No Memory configuration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'No Memory configuration description:
1. Does not save conversation history
2. Each conversation is independent
3. No additional configuration required
4. Suitable for scenarios with high privacy requirements' WHERE `id` = 'Memory_nomem';

-- Local Short-term Memory configuration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'Local Short-term Memory configuration description:
1. Uses local storage to save conversation history
2. Summarizes conversation content through selected_module LLM
3. Data is saved locally and will not be uploaded to server
4. Suitable for privacy-conscious scenarios
5. No additional configuration required' WHERE `id` = 'Memory_mem_local_short';

-- Mem0AI Memoryconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://app.mem0.ai/dashboard/api-keys',
`remark` = 'Mem0AI Memoryconfiguration description:
1. Uses Mem0AI service to save conversation history
2. Requires API key
3. Network connection required
4. 1000 free calls per month
Application steps:
1. Visit https://app.mem0.ai/dashboard/api-keys
2. obtain API key
3. Fill in configuration file' WHERE `id` = 'Memory_mem0ai';

-- Update Intent model configuration description
-- No Intent Recognition configuration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'No Intent Recognition configuration description:
1. Does not perform intent recognition
2. All conversations are passed directly to LLM for processing
3. No additional configuration required
4. Suitable for simple conversation scenarios' WHERE `id` = 'Intent_nointent';

-- LLM Intent Recognitionconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'LLM Intent Recognitionconfiguration description:
1. Uses independent LLM for intent recognition
2. Default uses selected_module.LLM model
3. Can configure to use independent LLM (such as free ChatGLM LLM)
4. Strong versatility, but will increase processing time
5. Does not support IoT operations such as volume control
configuration description:
1. Specify the LLM to use in the llm fieldmodel
2. If not specified, uses selected_module.LLM model' WHERE `id` = 'Intent_intent_llm';

-- Function Call Intent Recognition configuration description
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'Function Call Intent Recognition configuration description:
1. Uses LLM function_call functionality for intent recognition
2. Requires the selected LLM to support function_call
3. Calls tools on demand, fast processing speed
4. Supports all IoT commands
5. Default loaded functions include:
   - handle_exit_intent（exit recognition）
   - play_music（music playback）
   - change_role（role switching）
   - get_weather（weather query）
   - get_news（news query）
configuration description:
1. Configure functional modules to load in the functions field
2. System has loaded basic functions by default, no need to configure repeatedly
3. Can add custom functional modules' WHERE `id` = 'Intent_function_call';

-- Update VAD model configuration description
-- SileroVADconfiguration description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://github.com/snakers4/silero-vad',
`remark` = 'SileroVAD configuration description:
1. Uses SileroVADmodelfor voice activity detection
2. Local inference, no network connection required
3. Need to download model files to models/snakers4_silero-vad directory
4. Configurable parameters:
   - threshold: 0.5（voice detection threshold）
   - min_silence_duration_ms: 700（minimum silence duration in milliseconds）
5. If speech pauses are relatively long, you can appropriately increase the value of min_silence_duration_ms' WHERE `id` = 'VAD_SileroVAD';
