DROP TABLE IF EXISTS ai_agent_voice_print;
create table ai_agent_voice_print (
  id varchar(32) NOT NULL COMMENT 'Voiceprint ID',
  agent_id varchar(32)  NOT NULL COMMENT 'Associated agent ID',
  source_name varchar(50)  NOT NULL COMMENT 'Name of the person whose voiceprint originated',
  introduce varchar(200) COMMENT 'Description of the person whose voiceprint originated',
  create_date DATETIME COMMENT 'Create Time',
  creator bigint COMMENT 'Creator',
  update_date DATETIME COMMENT 'Update Time',
  updater bigint COMMENT 'Updater',
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Intelligent body voiceprint table'