public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Dns: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var dns: Twilio.SendGrid.Path.V3.Whitelabel.Dns { .init(contract: contract) }
}
