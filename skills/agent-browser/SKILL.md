---
name: agent-browser
description: "Drive a real Chrome browser from the shell with the agent-browser CLI. Use when a task needs a live web page — navigating, filling forms, clicking, taking screenshots, extracting data, or testing a web app — or needs to automate an Electron desktop app."
allowed-tools: Bash(agent-browser:*), Bash(npx agent-browser:*)
---

# agent-browser

`agent-browser` loads its usage guide from the installed CLI before the first command, because the guide changes with every release and this file does not.

## Steps

1. **Load the guide.** Run `agent-browser skills get core` and read all of it before any other `agent-browser` command. It covers the snapshot-and-ref workflow, waiting, sessions, and troubleshooting for the installed version. When you need a command or flag it does not show, run `agent-browser skills get core --full` for the full reference. If the shell reports `agent-browser: command not found`, install it with `npm i -g agent-browser && agent-browser install` and run the command again.
2. **Load a specialised guide when the task matches one.** Run `agent-browser skills get <name>` for:
   - `electron`: Electron desktop apps such as VS Code, Slack, Discord, Figma, Notion
   - `slack`: reading or sending messages in a Slack workspace
   - `dogfood`: exploratory testing, QA, or a bug hunt across a web app
   - `derive-client`: recording a HAR and deriving a standalone API client for a site
   - `vercel-sandbox`: running inside Vercel Sandbox microVMs
   - `protected-vercel-deployments`: opening a Vercel deployment behind Vercel authentication
   - `agentcore`: AWS Bedrock AgentCore cloud browsers

   `agent-browser skills list` shows every guide the installed version ships.
3. **Do the task** by following the loaded guides.
4. **Leave no session of yours running.** Before you report back, whether the task succeeded, failed, or was abandoned, `agent-browser session list` shows none of the sessions you opened, and every session other agents opened is still there. A closed session can take a second or two to leave the list. A session left open keeps its Chrome running after you exit, and each one can hold a full CPU core and slow the whole machine.

## Observability dashboard

The dashboard runs on port 4848, separately from browser sessions, and can also be reached through a forwarded URL such as `https://dashboard.agent-browser.localhost`. Stay on the dashboard's origin when you use it: it proxies session tabs, status, and stream traffic itself, so session ports never need to be exposed.
