public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Settings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var settings: Twilio.SendGrid.Path.V3.User.Settings { .init(contract: contract) }
}
