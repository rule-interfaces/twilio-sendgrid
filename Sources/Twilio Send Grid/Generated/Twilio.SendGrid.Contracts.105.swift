public import Coder
public import IETF_RFC_9562
public import JSON
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Segment: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func segment(_ segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Marketing.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segment {
    public func get(queryJson: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.FullSegment {
        try await self.contract.v3.marketing.segments.get(segmentId: self.segmentId, TwilioSendGridContracts2.V3.Marketing.Segments.Request.GetQuery(queryJson: queryJson))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) -> JSON { try await self.contract.v3.marketing.segments.delete(segmentId: self.segmentId) }
}
