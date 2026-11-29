# alice

The command-line client for [Alice](https://alice.ursb.me): your conversations, schedule and to-dos, in the terminal and for agents.

This repository holds the release binaries and the install script. The source lives in the Alice app repository.

## Install

macOS (Apple Silicon / Intel) and Linux (x64 / arm64).

```sh
# Homebrew
brew install airingursb/tap/alice

# or the install script (checks SHA256 before installing)
curl -fsSL https://github.com/airingursb/alice-cli/releases/latest/download/install.sh | sh
```

## Sign in

```sh
alice login                 # confirm a code in the browser (app.alice.ursb.me/cli)
alice login --token <key>   # or paste a key from Alice › 我 › 连接 Agent
export ALICE_TOKEN=<key>    # agents and CI
```

## Use

```sh
alice todo list
alice todo add "周五前交 Q3 预算 @小王 !高"
alice todo status A-128 in_progress
alice todo comment A-128 "已经发给财务"
alice context today --budget 4k     # context for an agent
alice --help
```

`alice update` updates the binary in place (checked against SHA256SUMS).
