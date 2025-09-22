# MCP Endpoint Integration Guide

This tutorial uses Xiage's open-source MCP calculator function as an example to introduce how to integrate your custom MCP service into your endpoint.

The prerequisite for this tutorial is that your `xiaozhi-server` has already enabled the MCP endpoint functionality. If you haven't enabled it yet, you can enable it first according to [this tutorial](./mcp-endpoint-enable.md).

# How to integrate a simple MCP function for an agent, such as calculator functionality

### If you are using full module deployment
If you are using full module deployment, you can enter the management console, agent management, click `Configure Role`, and on the right side of `Intent Recognition`, there is an `Edit Functions` button.

Click this button. In the popup page, at the bottom, there will be `MCP Endpoint`. Normally, it will display this agent's `MCP Endpoint Address`. Next, we will extend this agent with a calculator function based on MCP technology.

This `MCP Endpoint Address` is very important, you will need it later.

### If you are using single module deployment
If you are using single module deployment and you have already configured the MCP endpoint address in the configuration file, then normally, when the single module deployment starts, it will output the following log.
```
250705[__main__]-INFO-Component initialization: vad successful SileroVAD
250705[__main__]-INFO-Component initialization: asr successful FunASRServer
250705[__main__]-INFO-OTA interface is          http://192.168.1.25:8002/xiaozhi/ota/
250705[__main__]-INFO-Vision analysis interface is     http://192.168.1.25:8002/mcp/vision/explain
250705[__main__]-INFO-MCP endpoint is        ws://192.168.1.25:8004/mcp_endpoint/mcp/?token=abc
250705[__main__]-INFO-Websocket address is    ws://192.168.1.25:8000/xiaozhi/v1/
250705[__main__]-INFO-=======The above addresses are websocket protocol addresses, do not access with browser=======
250705[__main__]-INFO-To test websocket, please open test_page.html in the test directory with Google Chrome
250705[__main__]-INFO-=============================================================
```

As shown above, the output `ws://192.168.1.25:8004/mcp_endpoint/mcp/?token=abc` from `MCP endpoint is` is your `MCP Endpoint Address`.

This `MCP Endpoint Address` is very important, you will need it later.

## Step 1: Download Xiage's MCP Calculator Project Code

Open the [calculator project](https://github.com/78/mcp-calculator) written by Xiage in your browser.

After opening, find a green button labeled `Code` on the page, click on it, and then you will see the `Download ZIP` button.

Click it to download the project source code archive. After downloading to your computer, extract it. At this point, its name might be `mcp-calculatorr-main`.
You need to rename it to `mcp-calculator`. Next, we use the command line to enter the project directory and install dependencies.


```bash
# Enter project directory
cd mcp-calculator

conda remove -n mcp-calculator --all -y
conda create -n mcp-calculator python=3.10 -y
conda activate mcp-calculator

pip install -r requirements.txt
```

## Step 2: Launch

Before launching, first copy the MCP endpoint address from your agent in the management console.

For example, my agent's MCP address is:
```
ws://192.168.1.25:8004/mcp_endpoint/mcp/?token=abc
```

Start entering the command:

```bash
export MCP_ENDPOINT=ws://192.168.1.25:8004/mcp_endpoint/mcp/?token=abc
```

After entering, start the program:

```bash
python mcp_pipe.py calculator.py
```

### If you are using management console deployment
If you are using management console deployment, after starting, you can enter the management console again, click refresh MCP connection status, and you will see the list of extended functions.

### If you are using single module deployment
If you are using single module deployment, when the device connects, it will output similar logs, indicating success:

```
250705 -INFO-Initializing MCP endpoint: wss://2662r3426b.vicp.fun/mcp_e 
250705 -INFO-Sending MCP endpoint initialization message
250705 -INFO-MCP endpoint connection successful
250705 -INFO-MCP endpoint initialization successful
250705 -INFO-Unified tool processor initialization complete
250705 -INFO-MCP endpoint server information: name=Calculator, version=1.9.4
250705 -INFO-Number of tools supported by MCP endpoint: 1
250705 -INFO-All MCP endpoint tools retrieved, client ready
250705 -INFO-Tool cache refreshed
250705 -INFO-Current supported function list: [ 'get_time', 'get_lunar', 'play_music', 'get_weather', 'handle_exit_intent', 'calculator']
```
If it contains `'calculator'`, it means the device will be able to call the calculator tool based on intent recognition.