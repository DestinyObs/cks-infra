resource "aws_internet_gateway" "this" {
	vpc_id = aws_vpc.main.id
	tags = merge(var.tags, {
		Name        = "${var.project}-${var.environment}-igw"
		Environment = var.environment
		Project     = var.project
	})
}
