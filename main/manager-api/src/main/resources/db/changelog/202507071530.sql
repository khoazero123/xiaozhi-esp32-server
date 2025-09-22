-- Add Alibaba Cloud Streaming TTS Provider
delete from `ai_model_provider` where id = 'SYSTEM_TTS_AliyunStreamTTS';
INSERT INTO `ai_model_provider` (`id`, `model_type`, `provider_code`, `name`, `fields`, `sort`, `creator`, `create_date`, `updater`, `update_date`) VALUES
('SYSTEM_TTS_AliyunStreamTTS', 'TTS', 'aliyun_stream', 'Alibaba Cloud TTS (Streaming)', '[{"key":"appkey","label":"App Key","type":"string"},{"key":"token","label":"Temporary Token","type":"string"},{"key":"access_key_id","label":"AccessKey ID","type":"string"},{"key":"access_key_secret","label":"AccessKey Secret","type":"string"},{"key":"host","label":"Service Address","type":"string"},{"key":"voice","label":"Default Voice","type":"string"},{"key":"format","label":"Audio Format","type":"string"},{"key":"sample_rate","label":"Sample Rate","type":"number"},{"key":"volume","label":"Volume","type":"number"},{"key":"speech_rate","label":"Speech Rate","type":"number"},{"key":"pitch_rate","label":"Pitch Rate","type":"number"},{"key":"output_dir","label":"Output Directory","type":"string"}]', 15, 1, NOW(), 1, NOW());

-- Add Alibaba Cloud Streaming TTS Model Configuration
delete from `ai_model_config` where id = 'TTS_AliyunStreamTTS';
INSERT INTO `ai_model_config` VALUES ('TTS_AliyunStreamTTS', 'TTS', 'AliyunStreamTTS', 'Alibaba Cloud TTS (Streaming)', 0, 1, '{\"type\": \"aliyun_stream\", \"appkey\": \"\", \"token\": \"\", \"access_key_id\": \"\", \"access_key_secret\": \"\", \"host\": \"nls-gateway-cn-beijing.aliyuncs.com\", \"voice\": \"longxiaochun\", \"format\": \"pcm\", \"sample_rate\": 16000, \"volume\": 50, \"speech_rate\": 0, \"pitch_rate\": 0, \"output_dir\": \"tmp/\"}', NULL, NULL, 18, NULL, NULL, NULL, NULL);

-- Update Alibaba Cloud Streaming TTS Configuration Description
UPDATE `ai_model_config` SET 
`doc_link` = 'https://nls-portal.console.aliyun.com/',
`remark` = 'Alibaba Cloud Streaming TTS Configuration Guide:
1. Difference between Alibaba Cloud TTS and Alibaba Cloud (Streaming) TTS: Regular TTS is one-time synthesis, Streaming TTS is real-time streaming synthesis
2. Streaming TTS has lower latency and better real-time performance, suitable for voice interaction scenarios
3. Need to create an application in Alibaba Cloud Intelligent Speech Interaction Console and obtain authentication information
4. Supports CosyVoice large model voices with more natural sound quality
5. Supports real-time adjustment of volume, speech rate, pitch and other parameters
Application Steps:
1. Visit https://nls-portal.console.aliyun.com/ to activate Intelligent Speech Interaction service
2. Visit https://nls-portal.console.aliyun.com/applist to create project and get appkey
3. Visit https://nls-portal.console.aliyun.com/overview to get temporary token (or configure access_key_id and access_key_secret for automatic retrieval)
4. For dynamic token management, it is recommended to configure access_key_id and access_key_secret
5. You can choose servers in different regions such as Beijing, Shanghai to optimize latency
6. voice parameter supports CosyVoice large model voices, such as longxiaochun, longyueyue, etc.
For more parameter configuration information, please refer to: https://help.aliyun.com/zh/isi/developer-reference/real-time-speech-synthesis
' WHERE `id` = 'TTS_AliyunStreamTTS';

-- Add Alibaba Cloud Streaming TTS Voices
delete from `ai_tts_voice` where tts_model_id = 'TTS_AliyunStreamTTS';
-- Gentle Female Voice Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0001', 'TTS_AliyunStreamTTS', 'Long Xiaochun - Gentle Sister', 'longxiaochun', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0002', 'TTS_AliyunStreamTTS', 'Long Xiaoxia - Gentle Female', 'longxiaoxia', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0003', 'TTS_AliyunStreamTTS', 'Long Mei - Gentle Female', 'longmei', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 3, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0004', 'TTS_AliyunStreamTTS', 'Long Gui - Gentle Female', 'longgui', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL);
-- Mature Female Voice Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0005', 'TTS_AliyunStreamTTS', 'Long Yu - Mature Female', 'longyu', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 5, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0006', 'TTS_AliyunStreamTTS', 'Long Jiao - Mature Female', 'longjiao', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 6, NULL, NULL, NULL, NULL);
-- Male Voice Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0007', 'TTS_AliyunStreamTTS', 'Long Chen - Dubbed Film Male', 'longchen', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 7, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0008', 'TTS_AliyunStreamTTS', 'Long Xiu - Young Male', 'longxiu', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 8, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0009', 'TTS_AliyunStreamTTS', 'Long Cheng - Cheerful Male', 'longcheng', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 9, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0010', 'TTS_AliyunStreamTTS', 'Long Zhe - Mature Male', 'longzhe', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL);
-- Professional Broadcast Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0011', 'TTS_AliyunStreamTTS', 'Bella 2.0 - News Female', 'loongbella', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 11, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0012', 'TTS_AliyunStreamTTS', 'Stella 2.0 - Confident Female', 'loongstella', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 12, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0013', 'TTS_AliyunStreamTTS', 'Long Shu - News Male', 'longshu', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 13, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0014', 'TTS_AliyunStreamTTS', 'Long Jing - Serious Female', 'longjing', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL);
-- Special Voice Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0015', 'TTS_AliyunStreamTTS', 'Long Qi - Lively Child Voice', 'longqi', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 15, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0016', 'TTS_AliyunStreamTTS', 'Long Hua - Lively Girl Child', 'longhua', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0017', 'TTS_AliyunStreamTTS', 'Long Wu - Nonsensical Male', 'longwu', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0018', 'TTS_AliyunStreamTTS', 'Long Dachui - Humorous Male', 'longdachui', 'Chinese and Chinese-English Mixed', NULL, NULL, NULL, NULL, 18, NULL, NULL, NULL, NULL);
-- Cantonese Series
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0019', 'TTS_AliyunStreamTTS', 'Long Jiayi - Cantonese Female', 'longjiayi', 'Cantonese and Cantonese-English Mixed', NULL, NULL, NULL, NULL, 19, NULL, NULL, NULL, NULL);
INSERT INTO `ai_tts_voice` VALUES ('TTS_AliyunStreamTTS_0020', 'TTS_AliyunStreamTTS', 'Long Tao - Cantonese Female', 'longtao', 'Cantonese and Cantonese-English Mixed', NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL);
