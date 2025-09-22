-- VLLM模型供应器
delete from `ai_model_provider` where id = 'SYSTEM_ASR_DoubaoStreamASR';
INSERT INTO `ai_model_provider` (`id`, `model_type`, `provider_code`, `name`, `fields`, `sort`, `creator`, `create_date`, `updater`, `update_date`) VALUES
('SYSTEM_ASR_DoubaoStreamASR', 'ASR', 'doubao_stream', 'Volcano Engine Speech Recognition(Stream)', '[{"key":"appid","label":"Application ID","type":"string"},{"key":"access_token","label":"Access Token","type":"string"},{"key":"cluster","label":"Cluster","type":"string"},{"key":"boosting_table_name","label":"Hot Word File Name","type":"string"},{"key":"correct_table_name","label":"Replacement Word File Name","type":"string"},{"key":"output_dir","label":"Output Directory","type":"string"}]', 3, 1, NOW(), 1, NOW());


-- VLLM模型配置
delete from `ai_model_config` where id = 'ASR_DoubaoStreamASR';
INSERT INTO `ai_model_config` VALUES ('ASR_DoubaoStreamASR', 'ASR', 'DoubaoStreamASR', 'Doubao Speech Recognition(Stream)', 0, 1, '{\"type\": \"doubao_stream\", \"appid\": \"\", \"access_token\": \"\", \"cluster\": \"volcengine_input_common\", \"output_dir\": \"tmp/\"}', NULL, NULL, 3, NULL, NULL, NULL, NULL);


-- 更新豆包ASR配置说明
UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/speech/app',
`remark` = 'Doubao ASR Configuration Instructions：
1. The difference between Doubao ASR and Doubao(Stream)ASR is that Doubao ASR is charged per time, and Doubao(Stream)ASR is charged per time.
2. Generally speaking, the one charged per time is cheaper, but Doubao(Stream)ASR uses large model technology, which is better.
3. You need to create an application in the Volcano Engine console and get appid and access_token
4. Supports Chinese speech recognition
5. Need network connection
6. The output file is saved in the tmp/ directory
Application steps：
1. Visit https://console.volcengine.com/speech/app
2. Create a new application
3. Get appid and access_token
4. Fill in the configuration file
If you need to set hot words, please refer to：https://www.volcengine.com/docs/6561/155738
' WHERE `id` = 'ASR_DoubaoASR';

UPDATE `ai_model_config` SET 
`doc_link` = 'https://console.volcengine.com/speech/app',
`remark` = 'Doubao ASR Configuration Instructions：
1. The difference between Doubao ASR and Doubao(Stream)ASR is that Doubao ASR is charged per time, and Doubao(Stream)ASR is charged per time.
2. Generally speaking, the one charged per time is cheaper, but Doubao(Stream)ASR uses large model technology, which is better.
3. You need to create an application in the Volcano Engine console and get appid and access_token
4. Supports Chinese speech recognition
5. Need network connection
6. The output file is saved in the tmp/ directory
Application steps：
1. Visit https://console.volcengine.com/speech/app
2. Create a new application
3. Get appid and access_token
4. Fill in the configuration file
If you need to set hot words, please refer to：https://www.volcengine.com/docs/6561/155738
' WHERE `id` = 'ASR_DoubaoStreamASR';
