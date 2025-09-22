# Xiaozhi ESP32 - Open Source Server HomeAssistant Integration Guide

[TOC]

-----

## Introduction

This document will guide you on how to integrate ESP32 devices with HomeAssistant.

## Prerequisites

- HomeAssistant is installed and configured
- The model I chose for this example is: Free ChatGLM, which supports function call capabilities

## Initial Setup (Required)

### 1. Get HomeAssistant Network Address Information

Please visit your Home Assistant network address. For example, my HA address is 192.168.4.7, with the default port 8123, so open in browser:

```
http://192.168.4.7:8123
```

> Manual method to query HA IP address **（Only when xiaozhi-esp32-server and HA are deployed on the same network device [e.g., same wifi]）**：
>
> 1. Enter Home Assistant (frontend).
>
> 2. Click **Settings** in the bottom left → **System** → **Network**.
>
> 3. Scroll to the bottom `Home Assistant website` section, in `local network`, click the `eye` button to see the current IP address (e.g., `192.168.1.10`) and network interface. Click `copy link` to copy directly.
>
>    ![image-20250504051716417](images/image-ha-integration-01.png)

Alternatively, if you have already set up a directly accessible Home Assistant OAuth address, you can also access it directly in the browser:

```
http://homeassistant.local:8123
```

### 2. Login to `Home Assistant` to Get Development Key

Login to `HomeAssistant`, click `bottom left avatar -> Profile`, switch to `Security` navigation bar, scroll to the bottom `Long-lived access tokens` to generate api_key, copy and save it. All subsequent methods require this api key and it only appears once (tip: you can save the generated QR code image and scan it later to extract the api key again).

## Method 1: Xiaozhi Community-Built HA Calling Function

### Feature Description

- If you need to add new devices later, this method requires manually restarting the `xiaozhi-esp32-server` to update device information **（Important）**.

- You need to ensure that `Xiaomi Home` has been integrated in HomeAssistant and Mi Home devices have been imported into `HomeAssistant`.

- You need to ensure that the `xiaozhi-esp32-server control panel` works normally.

- My `xiaozhi-esp32-server control panel` and `HomeAssistant` are deployed on the same machine on another port, version `0.3.10`

  ```
  http://192.168.4.7:8002
  ```


### Configuration Steps

#### 1. Login to `HomeAssistant` to Organize Device Control List

Login to `HomeAssistant`, click `Settings in the bottom left`, then enter `Devices & Services`, then click the top `Entities`.

Then search for switches you want to control in entities. After results appear, click one of the results in the list, which will show a switch interface.

In the switch interface, try clicking the switch to see if it turns on/off with our clicks. If it can be operated, it means it's properly connected.

Then find the settings button in the switch panel, click it to view the `Entity ID` of this switch.

Open a notepad and organize data in this format:

Location + English comma + Device name + English comma + `Entity ID` + English semicolon

For example, I'm at the company, I have a toy light, its identifier is switch.cuco_cn_460494544_cp1_on_p_2_1, so write this data:

```
公司,玩具灯,switch.cuco_cn_460494544_cp1_on_p_2_1;
```

Of course, in the end I might want to operate two lights, my final result is:

```
公司,玩具灯,switch.cuco_cn_460494544_cp1_on_p_2_1;
公司,台灯,switch.iot_cn_831898993_socn1_on_p_2_1;
```

This string is called "device list string" and needs to be saved for later use.

#### 2. Login to `Control Panel`

![image-20250504051716417](images/image-ha-integration-06.png)

Use admin account to login to `Control Panel`. In `Agent Management`, find your agent, then click `Configure Role`.

Set intent recognition to `Function Call` or `LLM Intent Recognition`. You'll see an `Edit Functions` button on the right. Click the `Edit Functions` button to pop up the `Function Management` dialog.

In the `Function Management` dialog, you need to check `HomeAssistant Device Status Query` and `HomeAssistant Device Status Modification`.

After checking, click `HomeAssistant Device Status Query` in `Selected Functions`, then configure your `HomeAssistant` address, key, and device list string in `Parameter Configuration`.

After editing, click `Save Configuration`, then the `Function Management` dialog will hide, then click save agent configuration.

After successful save, you can wake up the device for operation.

#### 3. Wake Up Device for Control

Try saying to the ESP32, "Turn on XXX light"

## Method 2: Using Home Assistant's Voice Assistant as LLM Tool

### Feature Description

- This method has a relatively serious disadvantage—**this method cannot use the function_call plugin capabilities of the Xiaozhi open source ecosystem**, because using Home Assistant as Xiaozhi's LLM tool transfers intent recognition capabilities to Home Assistant. However, **this method can experience native Home Assistant operation functions while maintaining Xiaozhi's chat capabilities**. If you're concerned about this, you can use [Method 3](##Method 3: Using Home Assistant's MCP Service (Recommended)), which is also supported by Home Assistant and can maximize the experience of Home Assistant functions.

### Configuration Steps:

#### 1. Configure Home Assistant's Large Model Voice Assistant.

**You need to configure Home Assistant's voice assistant or large model tool in advance.**

#### 2. Get Home Assistant's Voice Assistant Agent ID.

1. Enter the Home Assistant page. Click `Developer Tools` on the left.
2. In the opened `Developer Tools`, click the `Actions` tab (as shown in operation 1), in the page's `Actions` option bar, find or enter `conversation.process (Conversation-Process)` and select `Conversation: Process` (as shown in operation 2).

![image-20250504043539343](images/image-ha-integration-02.png)

3. Check the `Agent` option in the page, in the highlighted `Conversation Agent`, select the voice assistant name you configured in step 1. As shown, I have configured `ZhipuAi` and selected it.

![image-20250504043854760](images/image-ha-integration-03.png)

4. After selection, click `Enter YAML Mode` at the bottom left of the form.

![image-20250504043951126](images/image-ha-integration-04.png)

5. Copy the agent-id value, for example, mine in the figure is `01JP2DYMBDF7F4ZA2DMCF2AGX2` (for reference only).

![image-20250504044046466](images/image-ha-integration-05.png)

6. Switch to the `config.yaml` file of the Xiaozhi open source server `xiaozhi-esp32-server`, in the LLM configuration, find Home Assistant, set your Home Assistant network address, Api key and the agent_id you just queried.
7. Modify the `LLM` property of `selected_module` in the `config.yaml` file to `HomeAssistant`, and `Intent` to `nointent`.
8. Restart the Xiaozhi open source server `xiaozhi-esp32-server` to use normally.

## Method 3: Using Home Assistant's MCP Service (Recommended)

### Feature Description

- You need to integrate and install the HA integration—[Model Context Protocol Server](https://www.home-assistant.io/integrations/mcp_server/) in Home Assistant in advance.

- This method and Method 2 are both official HA solutions. Unlike Method 2, you can normally use the open source community-built plugins of the `xiaozhi-esp32-server`, while allowing you to use any LLM large model that supports function_call capabilities.

### Configuration Steps

#### 1. Install Home Assistant's MCP Service Integration.

Official integration URL—[Model Context Protocol Server](https://www.home-assistant.io/integrations/mcp_server/).

Or follow the manual operations below.

> - Go to Home Assistant page **[Settings > Devices & Services](https://my.home-assistant.io/redirect/integrations)**.
>
> - In the bottom right corner, select the **[Add Integration](https://my.home-assistant.io/redirect/config_flow_start?domain=mcp_server)** button.
>
> - From the list, select **Model Context Protocol Server**.
>
> - Follow the on-screen instructions to complete the setup.

#### 2. Configure Xiaozhi Open Source Server MCP Configuration Information

Enter the `data` directory and find the `.mcp_server_settings.json` file.

If you don't have a `.mcp_server_settings.json` file in your `data` directory:
- Copy the `mcp_server_settings.json` file from the root directory of the `xiaozhi-server` folder to the `data` directory and rename it to `.mcp_server_settings.json`
- Or [download this file](https://github.com/xinnan-tech/xiaozhi-esp32-server/blob/main/main/xiaozhi-server/mcp_server_settings.json), download it to the `data` directory and rename it to `.mcp_server_settings.json`

Modify this part of the content in `"mcpServers"`:

```json
"Home Assistant": {
      "command": "mcp-proxy",
      "args": [
        "http://YOUR_HA_HOST/mcp_server/sse"
      ],
      "env": {
        "API_ACCESS_TOKEN": "YOUR_API_ACCESS_TOKEN"
      }
},
```

Note:

1. **Replace Configuration:**
   - Replace `YOUR_HA_HOST` in `args` with your HA service address. If your service address already contains https/http (e.g., `http://192.168.1.101:8123`), just fill in `192.168.1.101:8123`.
   - Replace `YOUR_API_ACCESS_TOKEN` in `env` `API_ACCESS_TOKEN` with the development key api key you obtained earlier.
2. **If you add configuration inside the `"mcpServers"` brackets and there are no new `mcpServers` configurations after it, you need to remove the final comma `,`**, otherwise parsing may fail.

**Final effect reference (as follows)**:

```json
 "mcpServers": {
    "Home Assistant": {
      "command": "mcp-proxy",
      "args": [
        "http://192.168.1.101:8123/mcp_server/sse"
      ],
      "env": {
        "API_ACCESS_TOKEN": "abcd.efghi.jkl"
      }
    }
  }
```

#### 3. Configure Xiaozhi Open Source Server System Configuration

1. **Select any LLM large model that supports function_call as Xiaozhi's LLM chat assistant (but don't choose Home Assistant as LLM tool)**. The model I chose for this example is: Free ChatGLM, which supports function call capabilities, but sometimes the calls are not very stable. If you want stability, it's recommended to set the LLM to: DoubaoLLM, using the specific model_name: doubao-1-5-pro-32k-250115.

2. Switch to the `config.yaml` file of the Xiaozhi open source server `xiaozhi-esp32-server`, set your LLM large model configuration, and adjust the `Intent` of the `selected_module` configuration to `function_call`.

3. Restart the Xiaozhi open source server `xiaozhi-esp32-server` to use normally.