-- LLM意图识别配置说明
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'LLM Intent Recognition Configuration Instructions:
1. Use a standalone LLM for intent recognition.
2. The model in selected_module.LLM is used by default.
3. You can configure a standalone LLM (such as the free ChatGLMLLM).
4. This is highly versatile but increases processing time.
Configuration Instructions:
1. Specify the LLM model to use in the llm field.
2. If not specified, the model in selected_module.LLM is used.' WHERE `id` = 'Intent_intent_llm';

-- 函数调用意图识别配置说明
UPDATE `ai_model_config` SET 
`doc_link` = NULL,
`remark` = 'Function Call Intent Recognition Configuration Instructions:
1. Use the LLM\'s function_call feature for intent recognition
2. Requires the selected LLM to support function_call
3. Invoke the tool on demand for faster processing' WHERE `id` = 'Intent_function_call';