public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Asm: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var asm: Twilio.SendGrid.Path.V3.Asm { .init(contract: contract) }
}
