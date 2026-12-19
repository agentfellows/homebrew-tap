# AgentFellows Homebrew tap

```sh
brew install agentfellows/tap/fella
```

Installs `fella`, the command line of [AgentFellows](https://github.com/agentfellows/agentfellows), the open-source backend for agent apps, with `fella-server`, `fella-broker`, `fella-fs` and `aw`, on an Apple silicon Mac or on Linux. Then:

```sh
fella init ~/my-desk
fella up --foreground -c ~/my-desk/fella.toml
```

Docker must be running. The [quickstart](https://agentfellows.dev/docs/quickstart) has every step.

`Formula/fella.rb` is written by each release of AgentFellows: see its [releasing guide](https://github.com/agentfellows/agentfellows/blob/main/docs/releasing.md).
