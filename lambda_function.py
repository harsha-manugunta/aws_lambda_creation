
import json

def lambda_handler(event, context):

    print("Hello from AWS Lambda!")

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Hello Harsha! Lambda created using Terraform."
        })
    }
