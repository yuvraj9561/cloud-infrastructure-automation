
pipeline {
    agent any

    parameters {
        choice(
            name: 'TERRAFORM_ACTION',
            choices: ['PLAN', 'APPLY', 'DESTROY'],
            description: 'Select Terraform operation'
        )
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Repository checked out from GitHub'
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
                    sh 'checkov --directory . --framework terraform --config-file .checkov.yml'
                }
            }
        }

        stage('Terraform Plan') {
            when {
                expression {
                    params.TERRAFORM_ACTION == 'PLAN' ||
                    params.TERRAFORM_ACTION == 'APPLY'
                }
            }
            steps {
                dir('terraform') {
                    sh 'terraform plan -input=false -out=tfplan'
                }
            }
        }

        stage('Approve Deployment') {
            when {
                expression {
                    params.TERRAFORM_ACTION == 'APPLY'
                }
            }
            steps {
                input(
                    message: 'Approve Terraform deployment to AWS?',
                    ok: 'Deploy Infrastructure'
                )
            }
        }

        stage('Terraform Apply') {
            when {
                expression {
                    params.TERRAFORM_ACTION == 'APPLY'
                }
            }
            steps {
                dir('terraform') {
                    sh 'terraform apply -input=false -auto-approve tfplan'
                    sh 'terraform output'
                }
            }
        }

        stage('Approve Destroy') {
            when {
                expression {
                    params.TERRAFORM_ACTION == 'DESTROY'
                }
            }
            steps {
                input(
                    message: 'WARNING: This will destroy the Terraform-managed AWS infrastructure. Continue?',
                    ok: 'Destroy Infrastructure'
                )
            }
        }

        stage('Terraform Destroy') {
            when {
                expression {
                    params.TERRAFORM_ACTION == 'DESTROY'
                }
            }
            steps {
                dir('terraform') {
                    sh 'terraform destroy -input=false -auto-approve'
                }
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline completed successfully!'
        }

        failure {
            echo 'Terraform pipeline failed. Check the console output.'
        }

        always {
            echo "Selected Terraform action: ${params.TERRAFORM_ACTION}"
        }
    }
}
