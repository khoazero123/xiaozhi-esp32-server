-- Update HuoshanDoubleStreamTTS provider to add speech rate, pitch and other configurations
UPDATE `ai_model_provider`
SET fields = '[{"key": "ws_url", "type": "string", "label": "WebSocket URL"}, {"key": "appid", "type": "string", "label": "Application ID"}, {"key": "access_token", "type": "string", "label": "Access Token"}, {"key": "resource_id", "type": "string", "label": "Resource ID"}, {"key": "speaker", "type": "string", "label": "Default Voice"}, {"key": "speech_rate", "type": "number", "label": "Speech Rate(-50~100)"}, {"key": "loudness_rate", "type": "number", "label": "Volume(-50~100)"}, {"key": "pitch", "type": "number", "label": "Pitch(-12~12)"}]'
WHERE id = 'SYSTEM_TTS_HSDSTTS';

UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/speech/service/10007',
`remark` = 'Volcano Engine Speech Synthesis Service Configuration Instructions:
1. Visit https://www.volcengine.com/ to register and activate Volcano Engine account
2. Visit https://console.volcengine.com/speech/service/10007 to enable speech synthesis large model and purchase voices
3. Get appid and access_token at the bottom of the page
5. Resource ID is fixed as: volc.service_type.10029 (Large model speech synthesis and mixing)
6. Speech Rate: -50~100, optional, normal default value 0, can be filled -50~100
7. Volume: -50~100, optional, normal default value 0, can be filled -50~100
8. Pitch: -12~12, optional, normal default value 0, can be filled -12~12
9. Fill in the configuration file' WHERE `id` = 'TTS_HuoshanDoubleStreamTTS';