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

## Roguelike mode (v0.5)

Each run starts with 60 reputation and no points. Customers ask follow-ups when they have a reason to continue, or leave when satisfied or frustrated. Their 1–5 star rating and written review appear once the session ends. Reviews award 1, 3, 5, 9, or 13 points and change reputation by -20, -8, 0, +6, or +12 respectively, before upgrades. Zero reputation ends the run. Every three customers advances the stage; higher stages have more demanding reviews and customers become less patient from stage 3 onward. Spend points between sessions on premium traffic, a reputation buffer, longer sessions or a PR campaign. Run progress and best customer count are saved locally. Starting a new run resets points, reputation and upgrades. Previous conversations remain archived.

The default Qwen3 model now uses structured Ollama output for customer decisions and a separate end-of-chat review. Generation may take longer at session end. If an inference request fails, retry; no points are awarded for a failed review. Enter completes your response and Shift+Enter adds a line, with no on-screen instructions during the conversation.

## Prototype features

The fictional chatbot is named **Vela**, with a custom four-point star logo. Model controls, forum credits and diagnostics are tucked into Settings.

- ChatGPT-inspired desktop interface, reversed roles, dark/light modes, and saved conversation sidebar.
- Direct assistant typing in the conversation with no player composer; basic bold, inline code and fenced-code formatting after sending. The simulated human types into the bottom composer and sends the completed message.
- Simulated human personalities and short context-aware replies generated via local Ollama, using an explicitly labeled conversation transcript.
- Real opening topics from up to 58 Stack Exchange community identifiers across 48 topic groups. When a forum question is available, the first message uses its title directly, with its source, author and license available in Settings → Source credits. This avoids waiting for model loading before gameplay starts.
- Local question cache; disable "Fetch real forum questions" to use cached questions offline. If no unused cached questions are available, the game labels a built-in offline example explicitly.
- Switch between installed Ollama models in the sidebar. Refresh after installing another model.
- Retry failed responses without losing the player's answer.

## Model choice

The default is Qwen3 14B, a starting point for a 16 GB VRAM GPU. Actual speed depends on runtime settings, GPU memory use, model and context. The game uses an 4096-token context setting and retains the most recent 16 conversation messages plus the opening goal. Try another installed model if desired. Model quality is not guaranteed and simulated people can be inaccurate.

## Data and privacy

Player replies and dialogue are sent to the local Ollama endpoint (127.0.0.1:11434), not to the forum. Only public question-list requests are sent to Stack Exchange when live fetching is enabled. Question titles, source URLs, author credits and licenses are cached under %LOCALAPPDATA%\YoureTheAI. Conversation history is saved in the browser's local storage; deleting a conversation removes it from that game's history.

Source content retains its original license; adapted questions are credited to their source and marked as adaptations. The project is not affiliated with ChatGPT or Stack Exchange.

## Scope

Version 0.6 is a minimal gameplay prototype. Includes run-based scoring and upgrades; no accounts or native executable yet. Forum integration currently uses Stack Exchange titles only, not entire threads or Reddit. The browser is just the interface for the local game, not a hosted website.

## Troubleshooting v0.2

The first question no longer requires local inference. Offline mode opens a cached or built-in question immediately; live fetching has a short timeout. The first reply may take longer while Ollama loads the model. Check Settings for the latest error details and the terminal for loading diagnostics. If generation fails, use Retry user response. Run `ollama ps` in a second PowerShell window to see whether the model is running on GPU or CPU. For a direct inference test, run `ollama run qwen3:14b "Say hello in one sentence."`.

### v0.5 review fairness and manual reset

Reviews are written in the customer's first person; a perspective check requests a rewrite if needed without changing the rating. Relevant clarification and requests for necessary context count as constructive progress. Customers have more room to answer clarifications before the session limit, and a simulation-imposed ending must not count against the player. Three-star reviews no longer cost reputation. In Settings, Start new run asks for confirmation and resets reputation, points, upgrades and current progress while retaining archived conversations, model preferences and the best run. An in-progress conversation is abandoned without a review on reset. Older reviews remain unchanged.

### v0.6 topic diversity

The game selects a topic before consulting the forum cache. It avoids topic groups from the most recent 20 sessions, including prior runs, so a large cache of home repair posts cannot dominate the selection. The 48 groups include 58 distinct configured Stack Exchange site identifiers and 96 built-in example prompts, including conversational and creative requests that are not typical forum questions. If a chosen source is unavailable, an example from that topic is used instead of another random cached forum post. Offline examples can eventually repeat if the unused pool is exhausted. The existing cache and run progress are preserved.
