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
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts1.V3.User.Account.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Account.Reply.Get
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Account: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Account.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/account"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Account.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Account {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Account.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Account {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Account.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var type: TwilioSendGridContracts1.V3.User.Account.Reply.Get.TypeValue
        public var reputation: Double

        public init(type: TwilioSendGridContracts1.V3.User.Account.Reply.Get.TypeValue, reputation: Double) {
            self.type = type
            self.reputation = reputation
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Account.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Account.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Account.Reply.Get.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Account.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case paid
        case other(String)
    }
}
