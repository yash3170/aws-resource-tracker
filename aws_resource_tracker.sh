#!/bin/bash

###########################
# Author: Yash
# Date: 31st-May
#
# Version: v1
#
#  This script will report the AWS resource usage
###############################

#AWS S3
#AWS EC2
#AWS Lambda
#AWS IAM Users

set -x


# List s3 buckets
echo "Print list of s3 buckets"
aws s3 ls

# list EC2 instances
echo "print list of EC2 buckets"
aws ec2 describe-instances
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'
# list aws lamda

echo "print list of lambda function"
aws lambda list-functions

#list IAM users

echo "print list of Iam users"
aws iam list-users


