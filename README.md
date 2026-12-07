# ProxSkip article review

Two-page critical reading note on the ProxSkip paper, written for the APM 51178 collaborative learning course. The note covers the setting, the algorithm, the reproduction protocol, the results, a critical reading and suggestions.

## Build

```bash
make build    # dashes gate first, then latexmk to build/main.pdf
```

The final PDF is `build/main.pdf`. The `check` target runs the prose dash gate before any compilation.

## Structure

- `main.tex`: single-file source of the note
- `scripts/check-dashes.sh`: self-contained copy of the canonical prose dash gate
- `build/main.pdf`: compiled deliverable

## Push

```bash
make push     # GitLab first, then GitHub
```
