-- 智控台开启唤醒词加速
update `sys_params` set param_value = 'Hello Xiaozhi; Hello Xiaozhi; Hello Xiaoai; Hello Xiaoxin; Hello Xiaoxin; Hello Xiaomei; Xiaolong Xiaolong; Miaomiao; Xiaobin Xiaobin; Xiaobing Xiaobing; Hello!' where param_code = 'wakeup_words';
update `sys_params` set param_value = 'true' where param_code = 'enable_wakeup_words_response_cache';
