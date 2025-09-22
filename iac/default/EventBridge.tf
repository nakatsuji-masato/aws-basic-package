# ==========================================================
# EventBridge
# ==========================================================

module "Event01" {
    source = "../modules/eventBridge"
    name = "cron_test"
    schedule_expression = "cron(0 9 * * ? *)" # JST 18:00 = UTC 09:00
    target = "sns"
    target_arn = module.SNS01.sns.arn
    sns_message = "メッセージを定期的に通知しました"

    state = "DISABLED"

    depends_on = [ module.SNS01 ]
}