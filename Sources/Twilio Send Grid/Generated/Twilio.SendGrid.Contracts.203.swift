public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Asm.Group {
    public struct Suppressions: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let groupId: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm.Group {
    public var suppressions: Twilio.SendGrid.Path.V3.Asm.Group.Suppressions { .init(contract: contract, groupId: groupId) }
}

extension Twilio.SendGrid.Path.V3.Asm.Group.Suppressions {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Coder::Coder.Text<Email::Email.Address>] {
        try await self.contract.v3.asm.groups.suppressions.list(groupId: self.groupId, TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        recipientEmails: [Coder::Coder.Text<Email::Email.Address>],
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Reply.Create {
        try await self.contract.v3.asm.groups.suppressions.create(
            groupId: self.groupId,
            TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.Create(recipientEmails: recipientEmails)
        )
    }
}
