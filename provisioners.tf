resource "aws_instance" "i1"{
	ami="ami-0a62fb279d5f0d05e"
	subnet_id="subnet-021042d01f9a1393c"
	vpc_security_group_ids=["sg-04bcd3c78bf217c73"]
	instance_type="t3.micro"
	tags={
	   Name="MyWeb"
	}
}
