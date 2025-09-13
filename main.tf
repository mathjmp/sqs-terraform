resource "aws_sqs_queue" "aws-sqs-queue" {
    name = "aws-sqs-queue"
    delay_seconds = 60
    max_message_size = 2048
    message_retention_seconds = 86400
    receive_wait_time_seconds = 10
    redrive_policy = jsonencode({
        deadLetterTargetArn = aws_sqs_queue.aws-sqs-queue-dead-letter.arn
        maxReceiveCount = 5
    })

    tags = {
        Environment = "dev"
        Name = "aws-sqs-queue"
    }
}

resource "aws_sqs_queue" "aws-sqs-queue-dead-letter" {
    name = "aws-sqs-queue-dead-letter"
    delay_seconds = 60
    max_message_size = 2048
    message_retention_seconds = 86400
    receive_wait_time_seconds = 10

    tags = {
        Environment = "dev"
        Name = "aws-sqs-queue-dead-letter"
    }
}