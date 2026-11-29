
pipeline {
    agent any

    parameters {
        booleanParam(
            name: 'RUN_TERRAFORM_PLAN',
            defaultValue: false,
            description: 'Run Terraform Plan after AWS authentication is configured'
        )
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Source code checked out from GitHub'
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform -version'
            }
        }

        stage('Terraform Format Check') {
            steps {
                dir('terraform') {
                    sh 'terraform fmt -check -recursive'
                }
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform') {
                    sh 'terraform init -backend=false'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('terraform') {
                    sh 'terraform validate'
                }
            }
        }

        stage('TFLint') {
            steps {
                dir('terraform') {
                    sh 'tflint --init'
                    sh 'tflint'
                }
            }
        }

        stage('Checkov Security Scan') {
            steps {
                dir('terraform') {
                    sh 'checkov --directory . --framework terraform'
                }
            }
        }

        stage('Terraform Plan') {
            when {
                expression {
                    return params.RUN_TERRAFORM_PLAN
                }
            }
            steps {
                dir('terraform') {
                    sh 'terraform plan -input=false -refresh=false -lock=false -out=tfplan'
                }
            }
        }
    }

    post {
        success {
            echo 'Terraform CI pipeline completed successfully!'
        }

        failure {
            echo 'Terraform CI pipeline failed. Check the console output.'
        }
    }
}
