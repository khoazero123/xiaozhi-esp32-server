-- 修改自定义TTS接口请求定义
update `ai_model_provider` set `fields` =
'[{"key":"url","label":"Service Address","type":"string"},{"key":"method","label":"Request Method","type":"string"},{"key":"params","label":"Request Parameters","type":"dict","dict_name":"params"},{"key":"headers","label":"Request Headers","type":"dict","dict_name":"headers"},{"key":"format","label":"Audio Format","type":"string"},{"key":"output_dir","label":"Output Directory","type":"string"}]'
where `id` = 'SYSTEM_TTS_custom';

-- 修改自定义TTS配置说明
UPDATE `ai_model_config` SET
`doc_link` = NULL,
`remark` = 'Custom TTS Configuration Instructions:
1. Custom TTS interface service, request parameters can be customized, and many TTS services can be accessed
2. For example, KokoroTTS:
3. If only cpu is running: docker run -p 8880:8880 ghcr.io/remsky/kokoro-fastapi-cpu:latest
4. If only gpu is running: docker run --gpus all -p 8880:8880 ghcr.io/remsky/kokoro-fastapi-gpu:latest
Configuration Instructions:
1. Configure request parameters in params, using JSON format
   For example, KokoroTTS: { "input": "{prompt_text}", "speed": 1, "voice": "zm_yunxi", "stream": true, "download_format": "mp3", "response_format": "mp3", "return_download_link": true }
2. Configure request headers in headers
3. Set return audio format' WHERE `id` = 'TTS_CustomTTS';