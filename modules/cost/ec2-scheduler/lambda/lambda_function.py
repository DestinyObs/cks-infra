import os
import boto3

INSTANCE_IDS = os.environ["INSTANCE_IDS"].split(",")
ACTION = os.environ["ACTION"].lower()

ec2 = boto3.client("ec2")

def lambda_handler(event, context):
	if ACTION == "start":
		response = ec2.start_instances(InstanceIds=INSTANCE_IDS)
		print(f"Started instances: {INSTANCE_IDS}")
		return response
	elif ACTION == "stop":
		response = ec2.stop_instances(InstanceIds=INSTANCE_IDS)
		print(f"Stopped instances: {INSTANCE_IDS}")
		return response
	else:
		raise ValueError(f"Unknown action: {ACTION}")
