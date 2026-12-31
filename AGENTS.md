# AGENTS.md

A minimal Jenkins declarative pipeline example.

## Usage

This repo has no application code to build — it exists to demonstrate a
Jenkins declarative pipeline. To try it:

1. Point a Jenkins pipeline job at this repo.
2. Jenkins reads `Jenkinsfile` and runs two stages. The `Build` stage shows the
   `VERSION` environment variable. The `Test` stage calls the `runTests`
   function, which runs `run-tests.sh`.

## Code Style

- Keep `Jenkinsfile` minimal and declarative (`pipeline { agent any ... }`).
- Increment `VERSION` in the `environment` block when demonstrating changes.

## CI/CD

- `.github/workflows/main.yml`: GitHub Actions workflow (see file for current
  checks; this repo's CI badge in README points to it).
- `.github/workflows/jenkins-lint.yml`: Runs jenkins-lint on the `Jenkinsfile`.
  It reads the version from `.pre-commit-config.yaml`. Do not write the version
  in the workflow.
- `.github/workflows/pre-commit.yml`: Runs all the pre-commit hooks on pull
  requests.

## Contributing

1. Branch from `main`.
2. Keep changes to `Jenkinsfile` small and illustrative — this is a teaching
   example, not a production pipeline.
3. Run `prek run --all-files`. Docker must be in operation.
4. Open a PR; CI runs the configured GitHub Actions workflows.
