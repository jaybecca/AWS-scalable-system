resource "aws_db_instance" "app_db" {
  identifier = "app-db"

  engine            = "mysql"
  instance_class    = "db.t3.micro"
  allocated_storage = 20

  username = "admin"
  password = "password123"

  db_subnet_group_name = aws_db_subnet_group.app_db_subnet_group.name

  skip_final_snapshot = true
}
resource "aws_db_subnet_group" "app_db_subnet_group" {
  name = "app-db-subnet-group-v2"

  subnet_ids = [
    "subnet-0e03eeca8a3cbab8b",
    "subnet-0b35f21883b18cdc6"
  ]

  tags = {
    Name = "App DB subnet group"
  }
}
