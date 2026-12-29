public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public struct Security: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public var security: Twilio.SendGrid.Path.V3.User.Webhooks.Security { .init(contract: contract) }
}
