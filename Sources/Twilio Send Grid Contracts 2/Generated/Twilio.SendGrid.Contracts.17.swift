public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            var v2: TwilioSendGridContracts2.V3.Marketing.Segments.V2 { get }
            func list(_ query: TwilioSendGridContracts2.V3.Marketing.Segments.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Segments.Reply.List
            func get(
                segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: TwilioSendGridContracts2.V3.Marketing.Segments.Request.GetQuery
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.FullSegment
            func delete(segmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Twilio.SendGrid.Failure) -> JSON
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/segments"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Segments.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/marketing/segments/2.0")
        "v3/marketing/segments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Segments.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/segments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ids: [String]?
        public var parentListIds: String?
        public var noParentListId: Bool?

        public init(ids: [String]? = nil, parentListIds: String? = nil, noParentListId: Bool? = nil) {
            self.ids = ids
            self.parentListIds = parentListIds
            self.noParentListId = noParentListId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var queryJson: Bool?

        public init(queryJson: Bool? = nil) {
            self.queryJson = queryJson
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.SegmentSummary]

        public init(results: [Twilio.SendGrid.SegmentSummary]) {
            self.results = results
        }
    }
}
