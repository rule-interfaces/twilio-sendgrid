public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Asm {
    public struct Groups: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Asm {
    public var groups: Twilio.SendGrid.Path.V3.Asm.Groups { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Asm.Groups {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Asm.Groups.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SuppressionGroup] {
        try await self.contract.v3.asm.groups.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Asm.Groups.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Reply.Create {
        try await self.contract.v3.asm.groups.create(headers, request)
    }
}
