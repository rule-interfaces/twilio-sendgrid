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

extension TwilioSendGridContracts3.V3.Asm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var suppressions: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions { get }
            func list(
                _ query: TwilioSendGridContracts3.V3.Asm.Groups.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SuppressionGroup]
            func create(
                _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Asm.Groups.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Reply.Create
            func get(groupId: String, _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Reply.Get
            func update(
                groupId: String,
                _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.Asm.Groups.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SuppressionGroup
            func delete(groupId: String, _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Asm.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/groups"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Asm.Groups.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/asm/groups"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Asm.Groups.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/groups"
        \.groupId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/asm/groups"
        \.groupId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Asm.Groups.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/asm/groups"
        \.groupId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: Int64?

        public init(id: Int64? = nil) {
            self.id = id
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var isDefault: Bool?

        public init(name: String? = nil, description: String? = nil, isDefault: Bool? = nil) {
            self.name = name
            self.description = description
            self.isDefault = isDefault
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var isDefault: Bool?

        public init(name: String? = nil, description: String? = nil, isDefault: Bool? = nil) {
            self.name = name
            self.description = description
            self.isDefault = isDefault
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var description: String
        public var isDefault: Bool

        public init(id: Int64, name: String, description: String, isDefault: Bool) {
            self.id = id
            self.name = name
            self.description = description
            self.isDefault = isDefault
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String?
        public var description: String?
        public var isDefault: Bool?
        public var unsubscribes: Int64?

        public init(id: Int64, name: String? = nil, description: String? = nil, isDefault: Bool? = nil, unsubscribes: Int64? = nil) {
            self.id = id
            self.name = name
            self.description = description
            self.isDefault = isDefault
            self.unsubscribes = unsubscribes
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
