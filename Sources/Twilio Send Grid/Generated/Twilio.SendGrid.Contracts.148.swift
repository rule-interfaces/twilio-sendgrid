public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.Segment {
    public struct Recipients: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let segmentId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Segment {
    public var recipients: Twilio.SendGrid.Path.V3.Contactdb.Segment.Recipients { .init(contract: contract, segmentId: segmentId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Segment.Recipients {
    public func list(
        _ query: TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListQuery,
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Reply.List {
        try await self.contract.v3.contactdb.segments.recipients.list(segmentId: self.segmentId, query, headers)
    }
}
