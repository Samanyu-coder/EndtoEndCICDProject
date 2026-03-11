pipeline {

    agent any

    tools {
        maven 'Maven'
        jdk 'JDK24'
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main', url: 'https://github.com/Samanyu-coder/EndtoEndCICDProject.git'
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean compile'
            }
        }

        stage('Run JUnit Tests') {
            steps {
                sh 'mvn test'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarServer') {
                    sh 'mvn clean verify sonar:sonar'
                }
            }
        }

        stage('Build with Maven') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Deploy to Tomcat') {
            steps {
                sh 'cp target/StudentManagementSystem.war /Users/samanyudeghuria/apache-tomcat-11.0.18/webapps/'
            }
        }

        stage('Start Tomcat Server') {
            steps {
                sh '/Users/samanyudeghuria/apache-tomcat-11.0.18/bin/startup.sh'
            }
        }

    }
}