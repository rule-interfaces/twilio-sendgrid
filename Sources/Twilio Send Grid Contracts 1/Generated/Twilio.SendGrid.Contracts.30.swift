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
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts1.V3.User.Credits.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Credits.Reply.Get
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Credits: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/credits"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Credits.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Credits {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Credits.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Credits {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Credits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var remain: Int64
        public var total: Int64
        public var overage: Int64
        public var used: Int64
        public var lastReset: String
        public var nextReset: String
        public var resetFrequency: String

        public init(remain: Int64, total: Int64, overage: Int64, used: Int64, lastReset: String, nextReset: String, resetFrequency: String) {
            self.remain = remain
            self.total = total
            self.overage = overage
            self.used = used
            self.lastReset = lastReset
            self.nextReset = nextReset
            self.resetFrequency = resetFrequency
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Credits.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Credits.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
