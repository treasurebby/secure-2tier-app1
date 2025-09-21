provider "aws" {
    region = "us-east-1"
} 

resource "aws_iam_user" "admin_user"{
    name = "admin_user"
}

resource "aws_iam_user_policy_attachment" "admin_attach"{
    user      = aws_iam_user.admin_user.name
    policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_user" "dev_user"{
    name = "dev_user"
}

resource "aws_iam_user_policy_attachment" "dev_attach_ec2"{
    user = aws_iam_user.dev_user.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}
resource "aws_iam_user_policy_attachment" "dev_attach_rds"{
    user = aws_iam_user.dev_user.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonRDSFullAccess"
}
resource "aws_iam_user_policy_attachment" "dev_attach_vpc"{
    user = aws_iam_user.dev_user.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonVPCFullAccess"
}

