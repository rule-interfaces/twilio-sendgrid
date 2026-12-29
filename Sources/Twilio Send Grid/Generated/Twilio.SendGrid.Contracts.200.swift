public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply.Create {
        try await self.contract.v3.asm.suppressions.global.create(headers, request)
    }
}
