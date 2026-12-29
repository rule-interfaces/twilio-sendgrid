public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Marketing: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var marketing: Twilio.SendGrid.Path.V3.Marketing { .init(contract: contract) }
}
