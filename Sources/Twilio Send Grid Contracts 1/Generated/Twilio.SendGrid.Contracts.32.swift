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
    public struct Password: Password.Interface, Sendable {
        public protocol Interface {
            func replace(
                _ headers: TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Password.Request.Replace
            ) async throws(Twilio.SendGrid.Failure) -> JSON
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Password: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Password.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/user/password"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Password.Request.Replace.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Password {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Password.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Password.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var newPassword: String
        public var oldPassword: String

        public init(newPassword: String, oldPassword: String) {
            self.newPassword = newPassword
            self.oldPassword = oldPassword
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
