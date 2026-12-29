public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Whitelabel: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var whitelabel: Twilio.SendGrid.Path.V3.Whitelabel { .init(contract: contract) }
}
