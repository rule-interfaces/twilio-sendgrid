public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct User: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var user: Twilio.SendGrid.Path.V3.User { .init(contract: contract) }
}
