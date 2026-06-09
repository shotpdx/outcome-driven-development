# Outcome-Driven Development

Skills, tools, and workflows for agentic AI development — measured by real-world coding performance. We use [DeepSWE](https://github.com/datacurve-ai/deep-swe) (113 tasks across TypeScript, Go, Python, JavaScript, and Rust) as our primary benchmark to evaluate whether interventions actually improve agent output.

## Quickstart

```bash
# Install dependencies and pull benchmark tasks
./eval/setup.sh

# Run the quick baseline (15 tasks, deterministic seed)
./eval/baseline.sh

# Run the full 113-task suite
./eval/baseline.sh --full

# Run a custom subset with any agent
./eval/run.sh claude-code 10

# Analyze agent trajectories
pier critique run
```

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [uv](https://docs.astral.sh/uv/getting-started/installation/)
- API keys (see `.env.example`)

## Structure

```
eval/
  setup.sh       # Install Pier + pull submodule
  run.sh         # Run evaluations
  baseline.sh    # Establish baseline scores
  deep-swe/      # DeepSWE benchmark (submodule)
```
