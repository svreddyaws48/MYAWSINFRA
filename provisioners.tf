resource "aws_key_pair" "kp"{
	key_name_prefix="tf-"
	public_key=file("./mykeytf.pub")
}
resource "aws_instance" "i1"{
	ami="ami-0a62fb279d5f0d05e"
	key_name=aws_key_pair.kp.key_name
	subnet_id="subnet-021042d01f9a1393c"
	vpc_security_group_ids=["sg-04bcd3c78bf217c73"]
	instance_type="t3.micro"
	tags={
	   Name="MyWeb"
	}
}
