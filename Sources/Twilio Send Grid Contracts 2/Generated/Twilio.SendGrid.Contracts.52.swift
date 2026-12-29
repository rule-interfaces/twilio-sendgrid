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

extension TwilioSendGridContracts2.V3.Contactdb.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            func list(
                listId: Int64,
                _ query: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Reply.List
            func create(listId: Int64, _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders, _ request: [String]) async throws(Twilio.SendGrid.Failure) -> JSON
            func add(listId: Int64, recipientId: String, _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.AddHeaders) async throws(Twilio.SendGrid.Failure) -> JSON
            func delete(listId: Int64, recipientId: String, _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/lists"
        \.listId
        "recipients"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/lists"
        \.listId
        "recipients"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders.self)
        HTTP.Body.json([String].self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/lists"
        \.listId
        "recipients"
        \.recipientId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.AddHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/lists"
        \.listId
        "recipients"
        \.recipientId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request {
    public struct AddHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var recipients: [Twilio.SendGrid.ContactdbRecipient200]?

        public init(recipients: [Twilio.SendGrid.ContactdbRecipient200]? = nil) {
            self.recipients = recipients
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.AddHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.AddHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
