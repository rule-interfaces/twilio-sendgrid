public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Segments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var refresh: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Refresh { get }
            func list(_ query: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AllSegments200
            func create(_ request: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx
            func get(segmentId: String, _ query: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx
            func update(segmentId: String, _ request: TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Segment2xx
            func delete(segmentId: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/segments/2.0"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/segments/2.0"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/segments/2.0"
        \.segmentId
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/segments/2.0"
        \.segmentId
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/segments/2.0"
        \.segmentId
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2 {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request {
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

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var queryDsl: String
        public var parentListIds: [String]?

        public init(name: String, queryDsl: String, parentListIds: [String]? = nil) {
            self.name = name
            self.queryDsl = queryDsl
            self.parentListIds = parentListIds
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var contactsSample: Bool?

        public init(contactsSample: Bool? = nil) {
            self.contactsSample = contactsSample
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Segments.V2.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var queryDsl: String?

        public init(name: String? = nil, queryDsl: String? = nil) {
            self.name = name
            self.queryDsl = queryDsl
        }
    }
}
