public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public struct Resend: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public var resend: Twilio.SendGrid.Path.V3.VerifiedSenders.Resend { .init(contract: contract) }
}
