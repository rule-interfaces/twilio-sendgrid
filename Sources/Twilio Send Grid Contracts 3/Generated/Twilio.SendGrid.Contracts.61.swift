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

extension TwilioSendGridContracts3.V3.Teammates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pending: Pending.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts3.V3.Teammates.Pending.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Pending.Reply.List
            func delete(token: String, _ headers: TwilioSendGridContracts3.V3.Teammates.Pending.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func resend(
                token: String,
                _ headers: TwilioSendGridContracts3.V3.Teammates.Pending.Request.ResendHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Pending.Reply.Resend
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Teammates.Pending.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/teammates/pending"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Pending.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/teammates/pending"
        \.token
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Pending.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/teammates/pending"
        \.token
        "resend"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Pending.Request.ResendHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request {
    public struct ResendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts3.V3.Teammates.Pending.Reply.List.Result]?

        public init(result: [TwilioSendGridContracts3.V3.Teammates.Pending.Reply.List.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resend: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var email: String?
        public var scopes: [String]?
        public var isAdmin: Bool?

        public init(token: String? = nil, email: String? = nil, scopes: [String]? = nil, isAdmin: Bool? = nil) {
            self.token = token
            self.email = email
            self.scopes = scopes
            self.isAdmin = isAdmin
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var scopes: [String]?
        public var isAdmin: Bool?
        public var token: String?
        public var expirationDate: Int64?

        public init(email: String? = nil, scopes: [String]? = nil, isAdmin: Bool? = nil, token: String? = nil, expirationDate: Int64? = nil) {
            self.email = email
            self.scopes = scopes
            self.isAdmin = isAdmin
            self.token = token
            self.expirationDate = expirationDate
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.ResendHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Pending.Request.ResendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
