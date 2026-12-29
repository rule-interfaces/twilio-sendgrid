public import Coder
public import IETF_RFC_9562
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2 {
    public struct Segment: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2 {
    public func segment(_ segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Marketing.Segments.V2.Segment { .init(contract: contract, segmentId: segmentId) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2.Segment {
    public func refresh(userTimeZone: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SegmentRefresh202 {
        try await self.contract.v3.marketing.segments.v2.refresh.refresh(
            segmentId: self.segmentId,
            TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Request.Refresh(userTimeZone: userTimeZone)
        )
    }
}
