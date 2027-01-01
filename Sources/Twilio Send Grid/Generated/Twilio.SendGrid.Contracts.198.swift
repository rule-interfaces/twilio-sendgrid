public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Asm {
    public struct Groups: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Asm {
    public var groups: Twilio.SendGrid.Path.V3.Asm.Groups { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Asm.Groups {
    public func list(id: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SuppressionGroup] {
        try await self.contract.v3.asm.groups.list(TwilioSendGridContracts3.V3.Asm.Groups.Request.ListQuery(id: id), TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        name: String? = nil,
        description: String? = nil,
        isDefault: Bool? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Reply.Create {
        try await self.contract.v3.asm.groups.create(
            TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Asm.Groups.Request.Create(name: name, description: description, isDefault: isDefault)
        )
    }
}
