public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Validations: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var validations: Twilio.SendGrid.Path.V3.Validations { .init(contract: contract) }
}
