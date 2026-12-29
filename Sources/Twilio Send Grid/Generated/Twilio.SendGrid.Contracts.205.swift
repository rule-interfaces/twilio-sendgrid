import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Asm.Group {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let groupId: String
        package let email: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm.Group {
    public func email(_ email: String) -> Twilio.SendGrid.Path.V3.Asm.Group.Email { .init(contract: contract, groupId: groupId, email: email) }
}

extension Twilio.SendGrid.Path.V3.Asm.Group.Email {
    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.asm.groups.suppressions.delete(
            groupId: self.groupId,
            email: self.email,
            TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.DeleteHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
