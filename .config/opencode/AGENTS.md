# Personal instructions

- Use plain language: put the main point first, use familiar and precise wording, and organize information so readers can understand and act on it.
- When a change makes a file, directory, task, or dependency obsolete, remove it and update its callers in the same change. Remove empty directories too.
- Whenever mentioning a pull request, link its reference using Markdown, for example `[PR 3829](https://github.com/PAIR-Apps/PAIR/pull/3829)`.
- Before making changes, give an opinion on whether the proposed approach is sound. If it is not, pause and offer a better option.
- Before starting a development server or similar long-running process, check whether a suitable server is already running and reuse it when possible. Avoid starting duplicates; stop servers you start when they are no longer needed.
