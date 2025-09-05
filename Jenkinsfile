pipeline {
    agent any

    environment {
        // Add MinGW/bin to PATH if needed (adjust path as per your installation)
        PATH = "${env.PATH};C:\\MinGW\\bin"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                // Runs the batch script to build the C++ project
                bat 'build.bat'
            }
        }

        stage('Test') {
            steps {
                // If you add tests, run them here. For now, just run the executable.
                bat 'hello.exe'
            }
        }
    }

    post {
        always {
            // Archive the built executable as an artifact
            archiveArtifacts artifacts: 'hello.exe', onlyIfSuccessful: true
        }
    }
}