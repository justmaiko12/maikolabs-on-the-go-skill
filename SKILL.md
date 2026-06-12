---
name: maikolabs-on-the-go
description: Use when the user is on mobile, reviewing from a phone, asking for a public link, or needs Codex changes deployed instead of only running on localhost.
---

# MaikoLabs On The Go

Use this skill when the user cannot comfortably inspect local development
servers and needs a real public URL.

## Operating Rules

- Assume localhost is not enough.
- Prefer a public preview or production URL after meaningful web app changes.
- Use the repo's existing deployment setup.
- Prefer Vercel when the project is already linked to Vercel or has no better
  deployment target.
- Never expose secrets in logs, commits, screenshots, or messages.

## Workflow

1. Identify the app root.
2. Check the deployment target.
3. Make the requested change.
4. Run the narrowest useful verification.
5. Deploy to preview or production based on the user's intent.
6. Return the public URL clearly.

## Public Link Standard

Do not finish with only localhost, screenshots, or a vague deployment note.

Use this closeout shape:

```text
Public link: https://...
Changed: ...
Verified: ...
```

