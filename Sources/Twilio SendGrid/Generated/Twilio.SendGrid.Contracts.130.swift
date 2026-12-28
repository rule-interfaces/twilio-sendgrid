public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Contactdb: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var contactdb: Twilio.SendGrid.Path.V3.Contactdb { .init(contract: contract) }
}
