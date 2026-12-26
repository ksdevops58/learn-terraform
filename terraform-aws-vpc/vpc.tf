resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr
    instance_tenancy = "default"
    enable_dns_hostnames = true

    tags = merge (
        var.vpc_tags,
        local.common_tags,
        {
        Name = "${local.common_name}-vpc"
        }
    )
}

resource "aws_internet_gateway" "main" {
    vpc_id = aws_vpc.main.id

    tags = merge (
        var.ig_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-igws"
        }

    )
}


resource "aws_subnet" "public" {
    count = length(var.public_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.public_subnet_cidrs[count.index]
    availability_zone = local.az_name[count.index]
    map_public_ip_on_launch = true

    tags = merge (
        var.public_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-public-subnet-${split("-",local.az_name[count.index])[2]}"#roboshop-dev-public-subnet-1a
        }
    ) 
}


resource "aws_subnet" "private" {
    count = length(var.private_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = local.az_name[count.index]

    tags = merge (
        var.private_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-private-subnet-${split("-",local.az_name[count.index])[2]}"
        }
    )
}

resource "aws_subnet" "database" {
    count= length(var.database_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.database_subnet_cidrs[count.index]
    availability_zone = local.az_name[count.index]

    tags = merge (
        var.database_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-database-subnet-${split("-",local.az_name[count.index])[2]}"
        }
    )
}


resource "aws_db_subnet_group" "roboshop" {
    name = local.common_name
    subnet_ids = aws_subnet.database[*].id

    tags = local.common_tags
} 

resource "aws_route_table" "public-route" {
    vpc_id = aws_vpc.main.id

    tags = merge (
        var.public_route_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-public-route"
        }
    )
}


resource "aws_route_table" "private-route" {
    vpc_id = aws_vpc.main.id

    tags = merge (
        var.private_route_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-private-route"#roboshop-dev-private-route
        }
    )
}


resource "aws_route_table" "database-route" {
    vpc_id = aws_vpc.main.id

    tags = merge (
        var.database_route_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-database-route"
        }
    )
}

resource "aws_route_table_association" "public" {
    count = length(var.public_subnet_cidrs)
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public-route.id
}

resource "aws_route_table_association" "private" {
    count = length(var.private_subnet_cidrs)
    subnet_id = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private-route.id
}

resource "aws_route_table_association" "database" {
    count = length(var.database_subnet_cidrs)
    subnet_id = aws_subnet.database[count.index].id
    route_table_id = aws_route_table.database-route.id
}

resource "aws_eip" "NAT" {
    #count = length(var.public_subnet_cidrs)
    domain = "vpc"

    tags = merge (
        var.eip_tags,
        local.common_tags,
        {
            Name = "${local.common_name}-nat"
        }
    )
}

resource "aws_nat_gateway" "main" {
    #count = length(var.public_subnet_cidrs)
    allocation_id = aws_eip.NAT.id
    subnet_id = aws_subnet.public[0].id

    tags = merge (
        var.nat_gateway_tags,
        local.common_tags
 )


depends_on = [ aws_internet_gateway.main ]

}  


resource "aws_route" "public" {
    route_table_id = aws_route_table.public-route.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id

}

resource "aws_route" "private" {
    route_table_id = aws_route_table.private-route.id
    destination_cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id

}

resource "aws_route" "database" {
    route_table_id = aws_route_table.database-route.id
    destination_cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
}

