public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Segments: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var segments: Twilio.SendGrid.Path.V3.Marketing.Segments { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments {
    public func list(
        ids: [String]? = nil,
        parentListIds: String? = nil,
        noParentListId: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Segments.Reply.List {
        try await self.contract.v3.marketing.segments.list(TwilioSendGridContracts2.V3.Marketing.Segments.Request.ListQuery(ids: ids, parentListIds: parentListIds, noParentListId: noParentListId))
    }
}
