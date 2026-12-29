public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public struct Batch: Sendable {
        package let contract: TwilioSendGridMailContracts.API
    }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public var batch: Twilio.SendGrid.Mail.Path.V3.Mail.Batch { .init(contract: contract) }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail.Batch {
    public func create(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Mail.Failure) -> Twilio.SendGrid.Mail.MailBatchResponse {
        try await self.contract.v3.mail.batch.create(TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.CreateHeaders(onBehalfOf: onBehalfOf))
    }
}
