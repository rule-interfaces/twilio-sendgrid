public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public struct Send: Sendable {
        package let contract: TwilioSendGridMailContracts.API
    }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail {
    public var send: Twilio.SendGrid.Mail.Path.V3.Mail.Send { .init(contract: contract) }
}

extension Twilio.SendGrid.Mail.Path.V3.Mail.Send {
    public func create(
        _ headers: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.CreateHeaders,
        _ request: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create
    ) async throws(Twilio.SendGrid.Mail.Failure) {
        try await self.contract.v3.mail.send.create(headers, request)
    }
}
