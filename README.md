# TeamLaw Bridge

Homebrew tap for the **TL Bridge** — connects [TeamLaw AI](https://teamlaw.ai) to local LLMs running on your Mac or a networked machine (Ollama, LM Studio, and more).

## Install

```sh
brew tap teamlaw/homebrew-bridge
brew install teamlaw/homebrew-bridge/tlbridge
```

## Usage

Start the bridge manually:

```sh
tlbridge
```

Start automatically on login:

```sh
brew services start tlbridge
```

Stop the bridge:

```sh
brew services stop tlbridge
```

## Requirements

- macOS or Linux
- A local LLM server running on your machine or local network — [Ollama](https://ollama.com), [LM Studio](https://lmstudio.ai), or any OpenAI-compatible endpoint
- A [TeamLaw AI](https://teamlaw.ai) account

---

[teamlaw.ai](https://teamlaw.ai)
