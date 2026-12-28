public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Recipients: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var recipients: Twilio.SendGrid.Path.V3.Recipients { .init(contract: contract) }
}
