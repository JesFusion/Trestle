terraform {
    
    required_version = ">= 1.6.0" # pining version to avoid breaks on resource updates

    required_providers {
      
      aws = {

        source = "hashicorp/aws"

        version = "~> 5.0"
      }


      random = {

        source = "hashicorp/random"

        version = "~> 3.6"
      }

    }

}




provider "aws" {

    region = var.the_aws_region

    
    default_tags {

        tags = {
            
            project = var.name_of_project

            owner = "Nwachukwu Jesse Chijioke"

        }

    }
  
}


