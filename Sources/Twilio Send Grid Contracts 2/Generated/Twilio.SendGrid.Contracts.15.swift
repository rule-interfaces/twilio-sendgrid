public import Coder
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Refresh: Refresh.Interface, Sendable {
        public protocol Interface {
            func refresh(
                segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Request.Refresh
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SegmentRefresh202
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/segments/2.0/refresh"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Request.Refresh.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        public var userTimeZone: String

        public init(userTimeZone: String) {
            self.userTimeZone = userTimeZone
        }
    }
}
