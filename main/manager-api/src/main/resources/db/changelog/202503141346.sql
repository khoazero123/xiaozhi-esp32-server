-- AI Model Provider Table
DROP TABLE IF EXISTS `ai_model_provider`;
CREATE TABLE `ai_model_provider` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Primary Key',
    `model_type` VARCHAR(20) COMMENT 'Model Type (Memory/ASR/VAD/LLM/TTS)',
    `provider_code` VARCHAR(50) COMMENT 'Provider Type',
    `name` VARCHAR(50) COMMENT 'Provider Name',
    `fields` JSON COMMENT 'Provider Field List (JSON Format)',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Order',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_model_provider_model_type` (`model_type`) COMMENT 'Index on model type for fast lookup of all providers under specific type'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI Model Provider Table';

-- AI Model Config Table
DROP TABLE IF EXISTS `ai_model_config`;
CREATE TABLE `ai_model_config` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Primary Key',
    `model_type` VARCHAR(20) COMMENT 'Model Type (Memory/ASR/VAD/LLM/TTS)',
    `model_code` VARCHAR(50) COMMENT 'Model Code (e.g. AliLLM, DoubaoTTS)',
    `model_name` VARCHAR(50) COMMENT 'Model Name',
    `is_default` TINYINT(1) DEFAULT 0 COMMENT 'Is Default Configuration (0=No, 1=Yes)',
    `is_enabled` TINYINT(1) DEFAULT 0 COMMENT 'Is Enabled',
    `config_json` JSON COMMENT 'Model Configuration (JSON Format)',
    `doc_link` VARCHAR(200) COMMENT 'Official Documentation Link',
    `remark` VARCHAR(255) COMMENT 'Remark',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Order',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_model_config_model_type` (`model_type`) COMMENT 'Index on model type for fast lookup of all configuration information under specific type'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI Model Config Table';

-- TTS Voice Table
DROP TABLE IF EXISTS `ai_tts_voice`;
CREATE TABLE `ai_tts_voice` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Primary Key',
    `tts_model_id` VARCHAR(32) COMMENT 'Corresponding TTS Model Primary Key',
    `name` VARCHAR(50) COMMENT 'Voice Name',
    `tts_voice` VARCHAR(50) COMMENT 'Voice Code',
    `languages` VARCHAR(50) COMMENT 'Languages',
    `voice_demo` VARCHAR(500) DEFAULT NULL COMMENT 'Voice Demo',
    `remark` VARCHAR(255) COMMENT 'Remark',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Order',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_tts_voice_tts_model_id` (`tts_model_id`) COMMENT 'Index on TTS model primary key for fast lookup of voice information for corresponding model'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='TTS Voice Table';

-- AI Agent Template Table
DROP TABLE IF EXISTS `ai_agent_template`;
CREATE TABLE `ai_agent_template` (
    `id` VARCHAR(32) NOT NULL COMMENT 'AI Agent Unique Identifier',
    `agent_code` VARCHAR(36) COMMENT 'AI Agent Code',
    `agent_name` VARCHAR(64) COMMENT 'AI Agent Name',
    `asr_model_id` VARCHAR(32) COMMENT 'Speech Recognition Model Identifier',
    `vad_model_id` VARCHAR(64) COMMENT 'Voice Activity Detection Identifier',
    `llm_model_id` VARCHAR(32) COMMENT 'Large Language Model Identifier',
    `tts_model_id` VARCHAR(32) COMMENT 'Text-to-Speech Model Identifier',
    `tts_voice_id` VARCHAR(32) COMMENT 'Voice Identifier',
    `mem_model_id` VARCHAR(32) COMMENT 'Memory Model Identifier',
    `intent_model_id` VARCHAR(32) COMMENT 'Intent Model Identifier',
    `system_prompt` TEXT COMMENT 'Character Setting Parameters',
    `lang_code` VARCHAR(10) COMMENT 'Language Code',
    `language` VARCHAR(10) COMMENT 'Interaction Language',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Weight',
    `creator` BIGINT COMMENT 'Creator ID',
    `created_at` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater ID',
    `updated_at` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI Agent Template Table';

-- AI Agent Table
DROP TABLE IF EXISTS `ai_agent`;
CREATE TABLE `ai_agent` (
    `id` VARCHAR(32) NOT NULL COMMENT 'AI Agent Unique Identifier',
    `user_id` BIGINT COMMENT 'User ID',
    `agent_code` VARCHAR(36) COMMENT 'AI Agent Code',
    `agent_name` VARCHAR(64) COMMENT 'AI Agent Name',
    `asr_model_id` VARCHAR(32) COMMENT 'Speech Recognition Model Identifier',
    `vad_model_id` VARCHAR(64) COMMENT 'Voice Activity Detection Identifier',
    `llm_model_id` VARCHAR(32) COMMENT 'Large Language Model Identifier',
    `tts_model_id` VARCHAR(32) COMMENT 'Text-to-Speech Model Identifier',
    `tts_voice_id` VARCHAR(32) COMMENT 'Voice Identifier',
    `mem_model_id` VARCHAR(32) COMMENT 'Memory Model Identifier',
    `intent_model_id` VARCHAR(32) COMMENT 'Intent Model Identifier',
    `system_prompt` TEXT COMMENT 'Character Setting Parameters',
    `lang_code` VARCHAR(10) COMMENT 'Language Code',
    `language` VARCHAR(10) COMMENT 'Interaction Language',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Weight',
    `creator` BIGINT COMMENT 'Creator ID',
    `created_at` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater ID',
    `updated_at` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_agent_user_id` (`user_id`) COMMENT 'Index on user for fast lookup of AI agent information under user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI Agent Table';

-- Device Information Table
DROP TABLE IF EXISTS `ai_device`;
CREATE TABLE `ai_device` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Device Unique Identifier',
    `user_id` BIGINT COMMENT 'Associated User ID',
    `mac_address` VARCHAR(50) COMMENT 'MAC Address',
    `last_connected_at` DATETIME COMMENT 'Last Connected Time',
    `auto_update` TINYINT UNSIGNED DEFAULT 0 COMMENT 'Auto Update Switch (0=Off/1=On)',
    `board` VARCHAR(50) COMMENT 'Device Hardware Model',
    `alias` VARCHAR(64) DEFAULT NULL COMMENT 'Device Alias',
    `agent_id` VARCHAR(32) COMMENT 'AI Agent ID',
    `app_version` VARCHAR(20) COMMENT 'Firmware Version Number',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Order',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_device_created_at` (`mac_address`) COMMENT 'Index on MAC for fast device information lookup'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Device Information Table';

-- Voiceprint Recognition Table
DROP TABLE IF EXISTS `ai_voiceprint`;
CREATE TABLE `ai_voiceprint` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Voiceprint Unique Identifier',
    `name` VARCHAR(64) COMMENT 'Voiceprint Name',
    `user_id` BIGINT COMMENT 'User ID (Associated with User Table)',
    `agent_id` VARCHAR(32) COMMENT 'Associated AI Agent ID',
    `agent_code` VARCHAR(36) COMMENT 'Associated AI Agent Code',
    `agent_name` VARCHAR(36) COMMENT 'Associated AI Agent Name',
    `description` VARCHAR(255) COMMENT 'Voiceprint Description',
    `embedding` LONGTEXT COMMENT 'Voiceprint Feature Vector (JSON Array Format)',
    `memory` TEXT COMMENT 'Associated Memory Data',
    `sort` INT UNSIGNED DEFAULT 0 COMMENT 'Sort Weight',
    `creator` BIGINT COMMENT 'Creator ID',
    `created_at` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater ID',
    `updated_at` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Voiceprint Recognition Table';

-- Chat History Table
DROP TABLE IF EXISTS `ai_chat_history`;
CREATE TABLE `ai_chat_history` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Chat ID',
    `user_id` BIGINT COMMENT 'User ID',
    `agent_id` VARCHAR(32) DEFAULT NULL COMMENT 'Chat Character',
    `device_id` VARCHAR(32) DEFAULT NULL COMMENT 'Device ID',
    `message_count` INT COMMENT 'Message Summary',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Chat History Table';

-- Chat Message Table
DROP TABLE IF EXISTS `ai_chat_message`;
CREATE TABLE `ai_chat_message` (
    `id` VARCHAR(32) NOT NULL COMMENT 'Chat Record Unique Identifier',
    `user_id` BIGINT COMMENT 'User Unique Identifier',
    `chat_id` VARCHAR(64) COMMENT 'Chat History ID',
    `role` ENUM('user', 'assistant') COMMENT 'Role (User or Assistant)',
    `content` TEXT COMMENT 'Chat Content',
    `prompt_tokens` INT UNSIGNED DEFAULT 0 COMMENT 'Prompt Token Count',
    `total_tokens` INT UNSIGNED DEFAULT 0 COMMENT 'Total Token Count',
    `completion_tokens` INT UNSIGNED DEFAULT 0 COMMENT 'Completion Token Count',
    `prompt_ms` INT UNSIGNED DEFAULT 0 COMMENT 'Prompt Duration (milliseconds)',
    `total_ms` INT UNSIGNED DEFAULT 0 COMMENT 'Total Duration (milliseconds)',
    `completion_ms` INT UNSIGNED DEFAULT 0 COMMENT 'Completion Duration (milliseconds)',
    `creator` BIGINT COMMENT 'Creator',
    `create_date` DATETIME COMMENT 'Created Date',
    `updater` BIGINT COMMENT 'Updater',
    `update_date` DATETIME COMMENT 'Updated Date',
    PRIMARY KEY (`id`),
    INDEX `idx_ai_chat_message_user_id_chat_id_role` (`user_id`, `chat_id`) COMMENT 'Composite index on User ID and Chat Session ID for fast chat record retrieval',
    INDEX `idx_ai_chat_message_created_at` (`create_date`) COMMENT 'Index on creation time for sorting or retrieving chat records by time'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Chat Message Table';
