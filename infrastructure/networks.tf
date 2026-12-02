resource "aws_vpc" "tres-vpc" {

    cidr_block = "10.0.0.0/16"

    enable_dns_support = true

    enable_dns_hostnames = true


    tags = {

        Name = "${var.name_of_project}-vpc"
    }
}





resource "aws_internet_gateway" "tres-igw" {
    vpc_id = aws_vpc.tres-vpc.id

    tags = {
        
        Name = "${var.name_of_project}-igw"
    }


}



resource "aws_subnet" "tres-public-sbt" {

    count = var.node_numbers

    vpc_id = aws_vpc.tres-vpc.id

    cidr_block = cidrsubnet(
        aws_vpc.tres-vpc.cidr_block,
        8,
        count.index
    )

    map_public_ip_on_launch = true

    availability_zone = data.aws_availability_zones.available-azs.names[count.index % length(data.aws_availability_zones.available-azs.names)]

    tags = {

        Name = "${var.name_of_project}-public-${count.index}"
    }
}




resource "aws_route_table" "tres-public-rtt" {

    vpc_id = aws_vpc.tres-vpc.id

    route {

        cidr_block = "0.0.0.0/0"

        gateway_id = aws_internet_gateway.tres-igw.id
    }

    tags = {

        Name = "${var.name_of_project}-public-rtt"
    }
}


resource "aws_route_table_association" "tres-rtta" {

    count = var.node_numbers

    subnet_id = aws_subnet.tres-public-sbt[count.index].id

    route_table_id = aws_route_table.tres-public-rtt.id
}














