public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Asm.Suppressions {
    public struct Global: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Asm.Suppressions {
    public var global: Twilio.SendGrid.Path.V3.Asm.Suppressions.Global { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Asm.Suppressions.Global {
    public func create(
        recipientEmails: [Coder::Coder.Text<Email::Email.Address>],
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply.Create {
        try await self.contract.v3.asm.suppressions.global.create(
            TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.Create(recipientEmails: recipientEmails)
        )
    }
}
