public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Devices: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var devices: Twilio.SendGrid.Path.V3.Devices { .init(contract: contract) }
}
