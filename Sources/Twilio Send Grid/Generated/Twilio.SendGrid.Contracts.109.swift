public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct AccessSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var accessSettings: Twilio.SendGrid.Path.V3.AccessSettings { .init(contract: contract) }
}
