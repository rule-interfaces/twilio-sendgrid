public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public struct Event: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public var event: Twilio.SendGrid.Path.V3.User.Webhooks.Event { .init(contract: contract) }
}
