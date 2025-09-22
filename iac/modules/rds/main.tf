# RDSセキュリティグループ設定
resource "aws_security_group" "rds_sg" {
  name        = "${var.name}-rds-sg"
  description = "'${var.name}' is Allow MySQL inbound traffic"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = var.ingress.from_port
    to_port     = var.ingress.to_port
    protocol    = var.ingress.protocl
    cidr_blocks = var.ingress.cidr_blocks
  }

  egress {
    from_port   = var.egress.from_port
    to_port     = var.egress.to_port
    protocol    = var.egress.protocl
    cidr_blocks = var.egress.cidr_blocks
  }

  tags = {
    Name = "RDS SG"
  }
}


# RDSサブネットグループ設定
resource "aws_db_subnet_group" "subnet_group" {
  name       = "${var.name}-subnet-group"
  subnet_ids = var.subnet_ids # 適切なサブネットを指定

  tags = {
    Name = "RDS Subnet Group"
  }
}

# RDSインスタンス作成
resource "aws_db_instance" "db" {
  identifier              = var.name
  engine                  = var.engine
  engine_version          = var.engine_version
  instance_class          = var.instance_class
  allocated_storage       = 20
  max_allocated_storage   = var.max_allocated_storage
  storage_type            = var.storage_type
  username                = var.username
  password                = var.password 
  db_name                 = var.db_name
  publicly_accessible     = var.publicly_accessible
  skip_final_snapshot     = var.skip_final_snapshot

  vpc_security_group_ids  = [ aws_security_group.rds_sg.id ]
  db_subnet_group_name    = aws_db_subnet_group.subnet_group.name
}