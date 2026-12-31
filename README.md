# Declarative pipeline example

[![CI](https://github.com/chorrell/declarative-pipeline-example/actions/workflows/main.yml/badge.svg)](https://github.com/chorrell/declarative-pipeline-example/actions/workflows/main.yml)
[![zizmor](https://github.com/chorrell/declarative-pipeline-example/actions/workflows/zizmor.yml/badge.svg)](https://github.com/chorrell/declarative-pipeline-example/actions/workflows/zizmor.yml)

A minimal [Jenkins declarative pipeline](https://www.jenkins.io/doc/book/pipeline/syntax/#declarative-pipeline)
example. There is no application code: the repository exists to show the
smallest useful `Jenkinsfile` and how to run it in CI without a Jenkins server.

## The pipeline

[`Jenkinsfile`](Jenkinsfile) has two stages that run on any agent:

- `Build` shows the `VERSION` from the `environment` block.
- `Test` calls the `runTests` function two times. The function is outside the
  `pipeline` block, and it runs [`run-tests.sh`](run-tests.sh). This script is an
  example. It only shows the name of the test suite.

```groovy
def runTests(String suite) {
  sh "./run-tests.sh ${suite}"
}

pipeline {
  agent any

  environment {
    VERSION = '1.1.0'
  }

  stages {
    stage('Build') {
      steps {
        echo "Building ${VERSION}"
      }
    }
    stage('Test') {
      steps {
        runTests('unit')
        runTests('integration')
      }
    }
  }
}
```

## Running it

### In Jenkins

1. Create a **Pipeline** (or **Multibranch Pipeline**) job.
2. Set **Definition** to *Pipeline script from SCM* and point it at this
   repository.
3. Run the job. The console output shows `Building 1.1.0`,
   `Running unit tests` and `Running integration tests`.

### In GitHub Actions

The [CI workflow](.github/workflows/main.yml) runs the `Jenkinsfile` on every
push and pull request to `main` using
[Jenkinsfile Runner](https://github.com/jenkinsci/jenkinsfile-runner-github-actions),
which starts a throwaway Jenkins inside the job — no Jenkins server needed.

## CI

| Workflow | What it does |
| --- | --- |
| [`main.yml`](.github/workflows/main.yml) | Runs the `Jenkinsfile` with Jenkinsfile Runner |
| [`zizmor.yml`](.github/workflows/zizmor.yml) | Audits the GitHub Actions workflows with [zizmor](https://docs.zizmor.sh/) |

Actions are pinned to commit SHAs, and Dependabot proposes updates monthly.

## Contributing

Keep changes to the `Jenkinsfile` small and illustrative — this is a teaching
example, not a production pipeline. Branch from `main` and open a pull request;
CI runs both workflows.

## License

[Mozilla Public License 2.0](LICENSE)
