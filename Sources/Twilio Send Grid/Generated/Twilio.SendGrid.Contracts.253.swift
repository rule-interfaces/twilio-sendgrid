public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser {
    public var stats: Twilio.SendGrid.Path.V3.Subuser.Stats { .init(contract: contract, subuserName: subuserName) }
}
