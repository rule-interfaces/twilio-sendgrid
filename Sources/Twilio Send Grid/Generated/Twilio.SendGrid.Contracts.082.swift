import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Segments {
    public struct Segment: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let segmentId: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments {
    public func segment(_ segmentId: String) -> Twilio.SendGrid.Path.V3.Marketing.Segments.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments.Segment {
    public func get(contactsSample: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx {
        try await self.contract.v3.marketing.segments.v2.get(segmentId: self.segmentId, TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.GetQuery(contactsSample: contactsSample))
    }

    public func update(name: String? = nil, queryDsl: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx {
        try await self.contract.v3.marketing.segments.v2.update(segmentId: self.segmentId, TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Update(name: name, queryDsl: queryDsl))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.marketing.segments.v2.delete(segmentId: self.segmentId) }
}
