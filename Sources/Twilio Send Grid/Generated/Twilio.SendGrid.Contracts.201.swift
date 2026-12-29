public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Asm.Suppressions {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm.Suppressions {
    public func email(_ email: String) -> Twilio.SendGrid.Path.V3.Asm.Suppressions.Email { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Asm.Suppressions.Email {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply.Get {
        try await self.contract.v3.asm.suppressions.global.get(email: self.email, TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.asm.suppressions.global.delete(email: self.email, TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
