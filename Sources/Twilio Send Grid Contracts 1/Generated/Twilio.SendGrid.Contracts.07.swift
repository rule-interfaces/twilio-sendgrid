public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Alerts: Alerts.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts1.V3.Alerts.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Alerts.Reply.List]
            func create(
                _ headers: TwilioSendGridContracts1.V3.Alerts.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Alerts.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Create
            func get(alertId: Int64, _ headers: TwilioSendGridContracts1.V3.Alerts.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Get
            func update(
                alertId: Int64,
                _ headers: TwilioSendGridContracts1.V3.Alerts.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.Alerts.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Alerts.Reply.Update
            func delete(alertId: Int64, _ headers: TwilioSendGridContracts1.V3.Alerts.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Alerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/alerts"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Alerts.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/alerts"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Alerts.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Alerts.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/alerts"
        \.alertId
        HTTP.Header.record(TwilioSendGridContracts1.V3.Alerts.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/alerts"
        \.alertId
        HTTP.Header.record(TwilioSendGridContracts1.V3.Alerts.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Alerts.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/alerts"
        \.alertId
        HTTP.Header.record(TwilioSendGridContracts1.V3.Alerts.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Alerts {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: TwilioSendGridContracts1.V3.Alerts.Request.Create.TypeValue
        public var emailTo: Coder::Coder.Text<Email::Email.Address>?
        public var frequency: String?
        public var percentage: Int64?

        public init(type: TwilioSendGridContracts1.V3.Alerts.Request.Create.TypeValue, emailTo: Coder::Coder.Text<Email::Email.Address>? = nil, frequency: String? = nil, percentage: Int64? = nil) {
            self.type = type
            self.emailTo = emailTo
            self.frequency = frequency
            self.percentage = percentage
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var emailTo: String?
        public var frequency: String?
        public var percentage: Int64?

        public init(emailTo: String? = nil, frequency: String? = nil, percentage: Int64? = nil) {
            self.emailTo = emailTo
            self.frequency = frequency
            self.percentage = percentage
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Alerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var emailTo: String
        public var id: Int64
        public var type: TwilioSendGridContracts1.V3.Alerts.Reply.List.TypeValue
        public var percentage: Int64?
        public var updatedAt: Int64?
        public var frequency: String?

        public init(
            createdAt: Int64,
            emailTo: String,
            id: Int64,
            type: TwilioSendGridContracts1.V3.Alerts.Reply.List.TypeValue,
            percentage: Int64? = nil,
            updatedAt: Int64? = nil,
            frequency: String? = nil
        ) {
            self.createdAt = createdAt
            self.emailTo = emailTo
            self.id = id
            self.type = type
            self.percentage = percentage
            self.updatedAt = updatedAt
            self.frequency = frequency
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var emailTo: Coder::Coder.Text<Email::Email.Address>
        public var id: Int64
        public var type: String
        public var updatedAt: Int64
        public var frequency: String?
        public var percentage: Int64?

        public init(createdAt: Int64, emailTo: Coder::Coder.Text<Email::Email.Address>, id: Int64, type: String, updatedAt: Int64, frequency: String? = nil, percentage: Int64? = nil) {
            self.createdAt = createdAt
            self.emailTo = emailTo
            self.id = id
            self.type = type
            self.updatedAt = updatedAt
            self.frequency = frequency
            self.percentage = percentage
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var emailTo: String
        public var id: Int64
        public var type: TwilioSendGridContracts1.V3.Alerts.Reply.Get.TypeValue
        public var updatedAt: Int64
        public var frequency: String?
        public var percentage: Int64?

        public init(createdAt: Int64, emailTo: String, id: Int64, type: TwilioSendGridContracts1.V3.Alerts.Reply.Get.TypeValue, updatedAt: Int64, frequency: String? = nil, percentage: Int64? = nil) {
            self.createdAt = createdAt
            self.emailTo = emailTo
            self.id = id
            self.type = type
            self.updatedAt = updatedAt
            self.frequency = frequency
            self.percentage = percentage
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var emailTo: String
        public var id: Int64
        public var type: TwilioSendGridContracts1.V3.Alerts.Reply.Update.TypeValue
        public var updatedAt: Int64
        public var frequency: String?
        public var percentage: Int64?

        public init(
            createdAt: Int64,
            emailTo: String,
            id: Int64,
            type: TwilioSendGridContracts1.V3.Alerts.Reply.Update.TypeValue,
            updatedAt: Int64,
            frequency: String? = nil,
            percentage: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.emailTo = emailTo
            self.id = id
            self.type = type
            self.updatedAt = updatedAt
            self.frequency = frequency
            self.percentage = percentage
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.List.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage_limit": .usageLimit
            case "stats_notification": .statsNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usageLimit: "usage_limit"
        case .statsNotification: "stats_notification"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.List {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usageLimit
        case statsNotification
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stats_notification": .statsNotification
            case "usage_limit": .usageLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statsNotification: "stats_notification"
        case .usageLimit: "usage_limit"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statsNotification
        case usageLimit
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.Get.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage_limit": .usageLimit
            case "stats_notification": .statsNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usageLimit: "usage_limit"
        case .statsNotification: "stats_notification"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usageLimit
        case statsNotification
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usage_limit": .usageLimit
            case "stats_notification": .statsNotification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usageLimit: "usage_limit"
        case .statsNotification: "stats_notification"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usageLimit
        case statsNotification
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Alerts.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
