public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Partners: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var partners: Twilio.SendGrid.Path.V3.Partners { .init(contract: contract) }
}
