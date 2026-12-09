
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Getting source code from GitHub'
                checkout scm
            }
        }

        
        stage('Check Flutter') {
            steps {
                bat 'git config --global --add safe.directory C:/src/flutter'
                bat 'flutter --version'
            }
        }


        stage('Install Dependencies') {
            steps {
                bat 'flutter pub get'
            }
        }

        stage('Code Analysis') {
            steps {
                bat 'flutter analyze'
            }
        }

        stage('Run Tests') {
            steps {
                bat 'flutter test'
            }
        }

        stage('Build APK') {
            steps {
                bat 'flutter build apk --release'
            }
        }
    }

    post {
        success {
            echo 'Flutter CI Pipeline completed successfully!'
            archiveArtifacts artifacts: 'build/app/outputs/flutter-apk/app-release.apk',
                             fingerprint: true
        }

        failure {
            echo 'Flutter CI Pipeline Failed!'
        }
    }
}
