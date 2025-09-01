# EC2 Scheduler Terraform Module

This module creates a Lambda function and EventBridge rule to start/stop EC2 instances on a schedule.

## Usage

```
module "ec2_scheduler_stop" {
	source              = "../../modules/cost/ec2-scheduler"
	instance_ids        = ["i-xxxxxxxxxxxxxxxxx"]
	action              = "stop"
	schedule_expression = "cron(0 22 * * ? *)" # 22:00 UTC
}

module "ec2_scheduler_start" {
	source              = "../../modules/cost/ec2-scheduler"
	instance_ids        = ["i-xxxxxxxxxxxxxxxxx"]
	action              = "start"
	schedule_expression = "cron(0 7 * * ? *)" # 07:00 UTC
}
```

## Lambda Function
The Lambda function expects two environment variables:
- `INSTANCE_IDS`: Comma-separated EC2 instance IDs
- `ACTION`: `start` or `stop`

## Permissions
The module creates an IAM role with permissions to start/stop/describe EC2 and write logs.
