variable "instance_ids" {
	description = "List of EC2 instance IDs to schedule."
	type        = list(string)
}

variable "action" {
	description = "Action to perform: start or stop."
	type        = string
}

variable "schedule_expression" {
	description = "EventBridge schedule expression (e.g. cron or rate)."
	type        = string
}
