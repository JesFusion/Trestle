variable "name_of_project" {

    default = "trestle"

    type = string

    description = "Short name that'll be in resource name and tags"
}


variable "the_aws_region" {

    default = "eu-west-1"

    type = string

    description = "The AWS region we'll be creating all the resources"
}



variable "instance" {

    default = "t3.small"

    type = string 

    description = "EC2 instance type for the two k3s nodes"
}


variable "node_numbers" {

    default = 2

    type = number

    description = "Number of nodes (ec2 instances) in the k3s cluster, ie, 1 server + 1 agent"
}



variable "cidr_address_allowed_for_ssh" {

    type = string

    description = "The CIDR address alloed to reach port 22 (the port that handles sshing)"
}


variable "name_of_key_pair" {

    type = string

    description = "Name of the EC2 key-pair that'll be used for ssh access"
}


variable "the_github_repo" {

    type = string

    description = "\"org/repo\" Github string allowed to assume the CI OIDC role"
  
}


data "aws_availability_zones" "available-azs" {
    state = "available"
}





