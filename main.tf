data "aws_iam_policy_document" "lambda_policy" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# 2. Create IAM role
resource "aws_iam_role" "lambda_role" {
  name               = "terraform_lambda_creation"
  assume_role_policy = data.aws_iam_policy_document.lambda_policy.json
}

# 3. Create cloud watch logging policy
resource "aws_iam_policy" "lambda_logging" {
  name        = "lambda_logging"
  path        = "/"
  description = "IAM policy for logging from Lambda"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]

        Resource = "arn:aws:logs:*:*:*"
      }
    ]
  })
}

# 4. Attach logging policy to IAM role
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.lambda_logging.arn
}

# 5. Create ZIP archive
data "archive_file" "file_path" {
  type        = "zip"
  source_file = "${path.module}/lambda_function.py"
  output_path = "${path.module}/lambda_function.zip"
}

# 6. Create Lambda function
resource "aws_lambda_function" "lambda_creation" {
  filename         = data.archive_file.file_path.output_path
  function_name    = "terraform_lambda_creation"
  role             = aws_iam_role.lambda_role.arn
  handler          = "lambda_function.lambda_handler"
  source_code_hash = data.archive_file.file_path.output_base64sha256

  runtime = "python3.12"


  depends_on = [
    aws_iam_role_policy_attachment.lambda_logs
  ]
}
