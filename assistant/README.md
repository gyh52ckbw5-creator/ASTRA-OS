# ASTRA Assistant

The assistant is a software component of ASTRA, separate from the low-level
operating system.

Planned components:
- Conversation interface
- Turkish speech-to-text and text-to-speech adapters
- Explicit user-controlled memory
- Task/intent router with permission checks
- Offline fallback for basic commands

Security principles:
- Ask before consequential actions
- Never silently record audio
- Show when the microphone is active
- Keep secrets and tokens out of Git
- Provide a way to inspect and clear stored assistant data
