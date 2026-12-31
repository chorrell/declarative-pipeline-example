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
