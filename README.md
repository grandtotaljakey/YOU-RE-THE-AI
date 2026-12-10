# You're the AI

A Windows-first, single-player reverse chatbot simulator. You type the assistant's answers; a local language model plays the human. No cloud AI or paid API.

## Quick start (Windows)

1. Install [Python 3.10 or newer](https://www.python.org/downloads/windows/) (enable Add Python to PATH).
2. Install [Ollama for Windows](https://ollama.com/download/windows) and launch it.
3. Download this repository as a ZIP and extract it, or clone it with Git.
4. Open PowerShell and run:

       ollama pull qwen3:14b

   This model is approximately 9.3 GB; allow additional disk and GPU memory for runtime.
5. Double-click **Play.bat**. Your default browser opens the game at http://127.0.0.1:8765.
6. Click **New conversation**, then type your reply. Type directly into the assistant's response in the conversation. Enter finishes your response; Shift+Enter creates a new line. The bottom composer belongs to the simulated human.

Alternatively, run `py game.py` (or `python game.py`) in the extracted directory. No pip packages required. Keep the terminal open while playing. Close it to stop the server.

## Prototype features

The fictional chatbot is named **Vela**, with a custom four-point star logo. Model controls, forum credits and diagnostics are tucked into Settings.

- ChatGPT-inspired desktop interface, reversed roles, dark/light modes, and saved conversation sidebar.
- Direct assistant typing in the conversation with no player composer; basic bold, inline code and fenced-code formatting after sending. The simulated human types into the bottom composer and sends the completed message.
- Simulated human personalities and short context-aware replies generated via local Ollama, using an explicitly labeled conversation transcript.
- Real opening topics from 15 public Stack Exchange communities. The first message uses a real question title directly, with its source, author and license available in Settings → Source credits. This avoids waiting for model loading before gameplay starts.
- Local question cache; disable "Fetch real forum questions" to use cached questions offline. If no unused cached questions are available, the game labels a built-in offline example explicitly.
- Switch between installed Ollama models in the sidebar. Refresh after installing another model.
- Retry failed responses without losing the player's answer.

## Model choice

The default is Qwen3 14B, a starting point for a 16 GB VRAM GPU. Actual speed depends on runtime settings, GPU memory use, model and context. The game uses an 4096-token context setting and retains the most recent 16 conversation messages plus the opening goal. Try another installed model if desired. Model quality is not guaranteed and simulated people can be inaccurate.

## Data and privacy

Player replies and dialogue are sent to the local Ollama endpoint (127.0.0.1:11434), not to the forum. Only public question-list requests are sent to Stack Exchange when live fetching is enabled. Question titles, source URLs, author credits and licenses are cached under %LOCALAPPDATA%\YoureTheAI. Conversation history is saved in the browser's local storage; deleting a conversation removes it from that game's history.

Source content retains its original license; adapted questions are credited to their source and marked as adaptations. The project is not affiliated with ChatGPT or Stack Exchange.

## Scope

Version 0.3 is a minimal gameplay prototype. No accounts, scoring, company management, or native executable yet. Forum integration currently uses Stack Exchange titles only, not entire threads or Reddit. The browser is just the interface for the local game, not a hosted website.

## Troubleshooting v0.2

The first question no longer requires local inference. Offline mode opens a cached or built-in question immediately; live fetching has a short timeout. The first reply may take longer while Ollama loads the model. Check Settings for the latest error details and the terminal for loading diagnostics. If generation fails, use Retry user response. Run `ollama ps` in a second PowerShell window to see whether the model is running on GPU or CPU. For a direct inference test, run `ollama run qwen3:14b "Say hello in one sentence."`.
