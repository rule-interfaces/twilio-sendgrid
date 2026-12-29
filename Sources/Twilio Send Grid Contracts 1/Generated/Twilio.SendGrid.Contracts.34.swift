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

extension TwilioSendGridContracts1.V3.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Username: Username.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts1.V3.User.Username.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Username.Reply.Get
            func replace(
                _ headers: TwilioSendGridContracts1.V3.User.Username.Request.ReplaceHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Username.Request.Replace
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Username.Reply.Replace
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Username.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/username"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Username.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/user/username"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Username.Request.ReplaceHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Username.Request.Replace.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Username {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Username.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var username: String?

        public init(username: String? = nil) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Username.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var userId: Int64

        public init(username: String, userId: Int64) {
            self.username = username
            self.userId = userId
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Username.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Username.Request.ReplaceHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Username.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
