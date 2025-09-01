variable "env" {
    description = "The environment for the infra"
    type        = string
}

variable "instance_type" {
    description = "Number of EC2 instances"
    type        = string
}

variable "ami_id" {
    description = "AMI ID for the EC2 instance"
    type        = string
  
}

variable "hash-key" {
    description = "value for hash key"
    type        = string
}

variable "bucket-name" {
    description = "Name of the S3 bucket"
    type        = string
  
}

variable "instance_count" {
    description = "Number of EC2 instances"
    type        = number
}


variable "volume_size" {
    description = "Size of the root volume in GB"
    type        = number
}