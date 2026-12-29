public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings {
    public struct Signed: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings {
    public var signed: Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.Signed { .init(contract: contract) }
}
