public import Twilio_Send_Grid_Mail_Types

extension Twilio.SendGrid.Mail.Path.V3 {
    public struct Mail: Sendable {
        package let contract: TwilioSendGridMailContracts.API
    }
}

extension Twilio.SendGrid.Mail.Path.V3 {
    public var mail: Twilio.SendGrid.Mail.Path.V3.Mail { .init(contract: contract) }
}
