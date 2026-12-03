# opencode

**opencode** is an open source coding agent. It is available as a terminal-based interface (TUI), a desktop app, or a web app, and it is designed to help you write, understand, and modify code directly in your projects.

At a high level, opencode:

- Works with the context of your repository and edits the project files.
- Connects to different LLM providers (Anthropic, OpenAI, Google, local models, etc.).
- Ships with built-in agents such as **build** (full access for development work) and **plan** (read-only, for analysis and planning), plus subagents for complex tasks.
- Can be customized and extended through config, plugins, MCP servers, commands, and skills.
- Is available for macOS, Linux, and Windows, as a CLI, desktop app, and web app.
- Is free software under the MIT license.

## Documentation

The official documentation is available at:

- **Docs:** <https://opencode.ai/docs>
- **GitHub repository:** <https://github.com/anomalyco/opencode>
- **Downloads (CLI and desktop):** <https://opencode.ai/download>

The docs cover installation, configuration, model providers, agents, commands, plugins, MCP, the CLI, the desktop app, and the web app.

## Quick install

You can install the CLI with one of the following methods:

```bash
# Install script
curl -fsSL https://opencode.ai/v2/install | bash

# Homebrew (macOS and Linux)
brew install anomalyco/tap/opencode-v2

# npm
npm install -g @opencode/cli@latest
```

Standalone binaries for macOS, Linux, and Windows are also available, along with the desktop app. See the [documentation](https://opencode.ai/docs) for all options.

## Basic usage

Once installed, run opencode inside your project directory:

```bash
opencode
```

This opens the terminal interface, where you can chat with the agent, ask for code changes, run commands, and review the results. You can switch agents with the `Tab` key.

## More information

- Docs: <https://opencode.ai/docs>
- Source code: <https://github.com/anomalyco/opencode>
- Downloads: <https://opencode.ai/download>
- Discord: <https://opencode.ai/discord>
