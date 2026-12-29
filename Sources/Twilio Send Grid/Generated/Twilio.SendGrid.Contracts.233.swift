public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public struct Verify: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public var verify: Twilio.SendGrid.Path.V3.VerifiedSenders.Verify { .init(contract: contract) }
}
