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
            Name = "${local.common_name}-public-subnet-${split("-",local.az_name[count.index])[2]}"
        }
    )
}