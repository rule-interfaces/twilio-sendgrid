public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public struct Parse: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks {
    public var parse: Twilio.SendGrid.Path.V3.User.Webhooks.Parse { .init(contract: contract) }
}
