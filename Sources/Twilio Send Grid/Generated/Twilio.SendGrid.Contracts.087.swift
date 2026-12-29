public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var stats: Twilio.SendGrid.Path.V3.Marketing.Stats { .init(contract: contract) }
}
