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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts3.V3.Scopes.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Scopes.Reply.Get
        }
    }
}

extension TwilioSendGridContracts3.V3.Scopes: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Scopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/scopes"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Scopes.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Scopes {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Scopes.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Scopes {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Scopes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]

        public init(scopes: [String]) {
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts3.V3.Scopes.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Scopes.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
