public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Asm {
    public struct Group: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let groupId: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm {
    public func group(_ groupId: String) -> Twilio.SendGrid.Path.V3.Asm.Group { .init(contract: contract, groupId: groupId) }
}

extension Twilio.SendGrid.Path.V3.Asm.Group {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Reply.Get {
        try await self.contract.v3.asm.groups.get(groupId: self.groupId, TwilioSendGridContracts3.V3.Asm.Groups.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(name: String? = nil, description: String? = nil, isDefault: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SuppressionGroup {
        try await self.contract.v3.asm.groups.update(
            groupId: self.groupId,
            TwilioSendGridContracts3.V3.Asm.Groups.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Asm.Groups.Request.Update(name: name, description: description, isDefault: isDefault)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.asm.groups.delete(groupId: self.groupId, TwilioSendGridContracts3.V3.Asm.Groups.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
