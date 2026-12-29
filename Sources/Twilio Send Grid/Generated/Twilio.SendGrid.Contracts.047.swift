public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Webhooks: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var webhooks: Twilio.SendGrid.Path.V3.User.Webhooks { .init(contract: contract) }
}
