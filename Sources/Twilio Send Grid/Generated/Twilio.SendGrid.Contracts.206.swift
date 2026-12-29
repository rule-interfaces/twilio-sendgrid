public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Asm {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm {
    public func email(_ email: String) -> Twilio.SendGrid.Path.V3.Asm.Email { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Asm.Email {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.Get {
        try await self.contract.v3.asm.suppressions.get(email: self.email, TwilioSendGridContracts3.V3.Asm.Suppressions.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
