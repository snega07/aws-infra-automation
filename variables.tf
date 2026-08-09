variable "region" {
    description = "The AWS region to deploy resources in"
    type        = string
    default     = "ap-south-1"
}
variable "secondary_region" {
    description = "The AWS secondary region to deploy resources in"
    type        = string
    default     = "ap-south-2"
}

variable "tags" {
    description = "A map of tags to assign to resources"
    type        = map(string)
    default     = {
        Environment = "dev"
        Project     = "infra-automation"
    }
}