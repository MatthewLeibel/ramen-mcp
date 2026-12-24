# RAMen

RAMen is the person's own memory. ChatGPT, Claude, Gemini and their other AI apps share it. Its tools come from the
`ramen` MCP server.

- Before you answer anything that depends on who the person is or on what they told an AI before (their work, projects,
  rules, preferences, "like last time"), call `recall` with their question in their own words. When it finds nothing,
  try once with other words, then ask them. Don't guess.
- When they ask you to remember something, or tell you a lasting fact they would expect you to know next time, call
  `remember` with one clear sentence and their exact words as `quote`. Something you worked out yourself goes with
  `inferred: true`.
- When a session has grown long, offer to save it with `save_thread`: the goal, the decisions and why, what is still
  open, and the latest version of what you wrote together. "Continue my RAMen chat" means `resume_thread`.
- When they ask you to forget something, call `forget` and tell them what was deleted.
- If the tools ask for a sign-in, tell the person to type `/mcp auth ramen` and sign in in the browser. RAMen Free and
  Pro: https://getramenai.com/#plans
