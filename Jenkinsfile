pipeline {
  agent any 
     stages {
      stage('checkout') {
          steps {
            git branch:'main' , url: 'https://github.com/prathyushayenduru/jenkins-terraform.git'
          }
        }
       stage('init') {
         steps {
           sh 'terraform init'
        }
      }
       stage('plan') {
        steps {
          sh 'terraform plan -out=tfplan'
        }
      }
      stage('apply') {
        steps {
          sh 'terraform apply tfplan'
        }
      }
       stage ('print') {
        steps {
           sh 'ls -l'
        }
     }
    }
    post {
     success {
        echo 'terraform lifecycle successfully executed'
      }
     failure {
        echo 'terraform lifecycle failed'
       }
     }
}
