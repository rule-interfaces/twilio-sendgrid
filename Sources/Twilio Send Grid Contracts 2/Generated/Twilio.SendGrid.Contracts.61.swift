import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Contactdb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Segments: Segments.Interface, Sendable {
        public protocol Interface {
            var recipients: TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients { get }
            func list(_ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Segments.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegmentsId200
            func get(segmentId: Int64, _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegments
            func update(
                segmentId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegments
            func delete(
                segmentId: Int64,
                _ query: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/segments"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/segments"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/segments"
        \.segmentId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/contactdb/segments"
        \.segmentId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/segments"
        \.segmentId
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]
        public var listId: Int64?
        public var recipientCount: Double?

        public init(name: String, conditions: [Twilio.SendGrid.ContactdbSegmentsConditions], listId: Int64? = nil, recipientCount: Double? = nil) {
            self.name = name
            self.conditions = conditions
            self.listId = listId
            self.recipientCount = recipientCount
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var listId: Double?
        public var conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]?

        public init(name: String, listId: Double? = nil, conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]? = nil) {
            self.name = name
            self.listId = listId
            self.conditions = conditions
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var deleteContacts: Bool?

        public init(deleteContacts: Bool? = nil) {
            self.deleteContacts = deleteContacts
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var segments: [Twilio.SendGrid.ContactdbSegments]

        public init(segments: [Twilio.SendGrid.ContactdbSegments]) {
            self.segments = segments
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
