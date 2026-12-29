import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Segments {
    public struct V2: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments {
    public var v2: Twilio.SendGrid.Path.V3.Marketing.Segments.V2 { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2 {
    public func list(ids: [String]? = nil, parentListIds: String? = nil, noParentListId: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AllSegments200 {
        try await self.contract.v3.marketing.segments.v2.list(
            TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.ListQuery(ids: ids, parentListIds: parentListIds, noParentListId: noParentListId)
        )
    }

    public func create(name: String, queryDsl: String, parentListIds: [String]? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx {
        try await self.contract.v3.marketing.segments.v2.create(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Create(name: name, queryDsl: queryDsl, parentListIds: parentListIds))
    }
}
