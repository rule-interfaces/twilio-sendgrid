public import Twilio_SendGrid_Contracts_3
public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3.Asm {
    public struct Suppressions: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Asm {
    public var suppressions: Twilio.SendGrid.Path.V3.Asm.Suppressions { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Asm.Suppressions {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.List] {
        try await self.contract.v3.asm.suppressions.list(TwilioSendGridContracts3.V3.Asm.Suppressions.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }
}
