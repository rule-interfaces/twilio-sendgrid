public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Sso: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var sso: Twilio.SendGrid.Path.V3.Sso { .init(contract: contract) }
}
