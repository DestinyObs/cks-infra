# EC2 Auto-shutdown/Startup Scheduler using Lambda and EventBridge

resource "aws_iam_role" "lambda" {
	name = "cks-ec2-scheduler-lambda-role"
	assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

data "aws_iam_policy_document" "lambda_assume" {
	statement {
		effect = "Allow"
		principals {
			type        = "Service"
			identifiers = ["lambda.amazonaws.com"]
		}
		actions = ["sts:AssumeRole"]
	}
}

resource "aws_iam_role_policy" "lambda_policy" {
	role = aws_iam_role.lambda.id
	policy = data.aws_iam_policy_document.lambda_policy.json
}

data "aws_iam_policy_document" "lambda_policy" {
	statement {
		effect = "Allow"
		actions = [
			"ec2:StartInstances",
			"ec2:StopInstances",
			"ec2:DescribeInstances"
		]
		resources = ["*"]
	}
	statement {
		effect = "Allow"
		actions = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"]
		resources = ["arn:aws:logs:*:*:*"]
	}
}

data "archive_file" "lambda_zip" {
	type        = "zip"
	source_dir  = "${path.module}/lambda"
	output_path = "${path.module}/lambda.zip"
}

resource "aws_lambda_function" "ec2_scheduler" {
	filename         = data.archive_file.lambda_zip.output_path
	function_name    = "cks-ec2-scheduler"
	role             = aws_iam_role.lambda.arn
	handler          = "lambda_function.lambda_handler"
	runtime          = "python3.12"
	source_code_hash = data.archive_file.lambda_zip.output_base64sha256
	environment {
		variables = {
			INSTANCE_IDS = join(",", var.instance_ids)
			ACTION       = var.action
		}
	}
}

resource "aws_cloudwatch_event_rule" "schedule" {
	name                = "cks-ec2-scheduler-${var.action}"
	schedule_expression = var.schedule_expression
}

resource "aws_cloudwatch_event_target" "lambda" {
	rule      = aws_cloudwatch_event_rule.schedule.name
	target_id = "lambda"
	arn       = aws_lambda_function.ec2_scheduler.arn
}

resource "aws_lambda_permission" "allow_events" {
	statement_id  = "AllowExecutionFromCloudWatch"
	action        = "lambda:InvokeFunction"
	function_name = aws_lambda_function.ec2_scheduler.function_name
	principal     = "events.amazonaws.com"
	source_arn    = aws_cloudwatch_event_rule.schedule.arn
}
