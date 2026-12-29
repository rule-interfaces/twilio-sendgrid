public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Segment: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let segmentId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public func segment(_ segmentId: Int64) -> Twilio.SendGrid.Path.V3.Contactdb.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Segment {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegments {
        try await self.contract.v3.contactdb.segments.get(segmentId: self.segmentId, TwilioSendGridContracts2.V3.Contactdb.Segments.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegments {
        try await self.contract.v3.contactdb.segments.update(segmentId: self.segmentId, headers, request)
    }

    public func delete(
        _ query: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteQuery,
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.contactdb.segments.delete(segmentId: self.segmentId, query, headers)
    }
}
