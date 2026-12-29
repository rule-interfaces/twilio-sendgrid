public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path {
    public struct V3: Sendable {
        package let contract: TwilioSendGridMailContracts.API
    }
}

extension Twilio.SendGrid.Mail.Path {
    public var v3: Twilio.SendGrid.Mail.Path.V3 { .init(contract: contract) }
}
