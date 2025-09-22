-- 添加阿里云流式ASR供应器
delete from `ai_model_provider` where id = 'SYSTEM_ASR_AliyunStreamASR';
INSERT INTO `ai_model_provider` (`id`, `model_type`, `provider_code`, `name`, `fields`, `sort`, `creator`, `create_date`, `updater`, `update_date`) VALUES
('SYSTEM_ASR_AliyunStreamASR', 'ASR', 'aliyun_stream', 'Alibaba Cloud Speech Recognition (Streaming)', '[{"key":"appkey","label":"Application AppKey","type":"string"},{"key":"token","label":"Temporary Token","type":"string"},{"key":"access_key_id","label":"AccessKey ID","type":"string"},{"key":"access_key_secret","label":"AccessKey Secret","type":"string"},{"key":"host","label":"Service Address","type":"string"},{"key":"max_sentence_silence","label":"Sentence detection time","type":"number"},{"key":"output_dir","label":"Output Directory","type":"string"}]', 6, 1, NOW(), 1, NOW());

-- 添加阿里云流式ASR模型配置
delete from `ai_model_config` where id = 'ASR_AliyunStreamASR';
INSERT INTO `ai_model_config` VALUES ('ASR_AliyunStreamASR', 'ASR', 'AliyunStreamASR', '阿里云语音识别(流式)', 0, 1, '{\"type\": \"aliyun_stream\", \"appkey\": \"\", \"token\": \"\", \"access_key_id\": \"\", \"access_key_secret\": \"\", \"host\": \"nls-gateway-cn-shanghai.aliyuncs.com\", \"max_sentence_silence\": 800, \"output_dir\": \"tmp/\"}', NULL, NULL, 8, NULL, NULL, NULL, NULL);

-- 更新阿里云流式ASR配置说明
UPDATE `ai_model_config` SET 
`doc_link` = 'https://nls-portal.console.aliyun.com/',
`remark` = 'Alibaba Cloud Streaming ASR Configuration Instructions:
1. The difference between Alibaba Cloud ASR and Alibaba Cloud (Streaming) ASR is that Alibaba Cloud ASR performs one-time recognition, while Alibaba Cloud (Streaming) ASR performs real-time streaming recognition.
2. Streaming ASR offers lower latency and better real-time performance, making it suitable for voice interaction scenarios.
3. You must create an application and obtain authentication information in the Alibaba Cloud Intelligent Voice Interaction Console.
4. Supports real-time speech recognition for Chinese, punctuation prediction, and reverse text normalization.
5. An internet connection is required, and output files are saved in the tmp/ directory.
Application Steps:
1. Visit https://nls-portal.console.aliyun.com/ to activate the Intelligent Voice Interaction service.
2. Visit https://nls-portal.console.aliyun.com/applist to create a project and obtain an appkey.
3. Visit https://nls-portal.console.aliyun.com/overview to obtain a temporary token (or configure access_key_id and access_key_secret to obtain one automatically).
4. For dynamic token management, we recommend configuring access_key_id and access_key_secret.
5. The max_sentence_silence parameter controls the sentence silence detection time (in milliseconds). The default is 800ms.
For more information on parameter configuration, please refer to: https://help.aliyun.com/zh/isi/developer-reference/real-time-speech-recognition
' WHERE `id` = 'ASR_AliyunStreamASR';
