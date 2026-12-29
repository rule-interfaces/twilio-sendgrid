public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Asm.Group.Suppressions {
    public struct Search: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let groupId: String
    }
}

extension Twilio.SendGrid.Path.V3.Asm.Group.Suppressions {
    public var search: Twilio.SendGrid.Path.V3.Asm.Group.Suppressions.Search { .init(contract: contract, groupId: groupId) }
}

extension Twilio.SendGrid.Path.V3.Asm.Group.Suppressions.Search {
    public func create(
        _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> [Coder::Coder.Text<Email::Email.Address>] {
        try await self.contract.v3.asm.groups.suppressions.search.create(groupId: self.groupId, headers, request)
    }
}
