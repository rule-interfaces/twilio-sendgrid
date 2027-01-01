import Twilio_Send_Grid_Contracts_2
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
        name: String,
        listId: Double? = nil,
        conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegments {
        try await self.contract.v3.contactdb.segments.update(
            segmentId: self.segmentId,
            TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Update(name: name, listId: listId, conditions: conditions)
        )
    }

    public func delete(deleteContacts: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.contactdb.segments.delete(
            segmentId: self.segmentId,
            TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteQuery(deleteContacts: deleteContacts),
            TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
