public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public struct BatchStep: Sendable {
        package let contract: TwilioSendGridMailContracts.API
        package let batchId: String
    }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public func batch(_ batchId: String) -> Twilio.SendGrid.Mail.Path.V3.Mail.BatchStep { .init(contract: contract, batchId: batchId) }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail.BatchStep {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Mail.Failure) -> Twilio.SendGrid.Mail.MailBatchResponse {
        try await self.contract.v3.mail.batch.get(batchId: self.batchId, TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
