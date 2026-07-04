output "networking_module_resources" {
  description = "Outputs from the networking module"
  value = {
    vpc_id                = aws_vpc.main.id
    public_subnet_ids     = aws_subnet.public.*.id
    private_subnet_ids    = aws_subnet.private[*].id
    public_route_table_id = aws_route_table.public.id
    private_route_table_id = aws_route_table.private.id
  }
}