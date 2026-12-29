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
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var recipients: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients { get }
            func list(_ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbList2xx
            func delete(_ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteHeaders, _ request: [Int64]) async throws(Twilio.SendGrid.Failure)
            func get(listId: Int64, _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbList2xx
            func update(
                listId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Reply.Update
            func delete(
                listId: Int64,
                _ query: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdHeaders
            ) async throws(Twilio.SendGrid.Failure) -> JSON
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/lists"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/lists"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteHeaders: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/lists"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteHeaders.self)
        HTTP.Body.json([Int64].self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/lists"
        \.listId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/contactdb/lists"
        \.listId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.DeleteListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/lists"
        \.listId
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteListIdQuery: Hashable, Sendable, Form.Coded {
        public var deleteContacts: Bool?

        public init(deleteContacts: Bool? = nil) {
            self.deleteContacts = deleteContacts
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request {
    public struct DeleteListIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var lists: [Twilio.SendGrid.ContactdbList2xx]

        public init(lists: [Twilio.SendGrid.ContactdbList2xx]) {
            self.lists = lists
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var recipientCount: Int64?

        public init(id: Int64? = nil, name: String? = nil, recipientCount: Int64? = nil) {
            self.id = id
            self.name = name
            self.recipientCount = recipientCount
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
