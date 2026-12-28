public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Test: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var test: Twilio.SendGrid.Path.V3.Marketing.Test { .init(contract: contract) }
}
