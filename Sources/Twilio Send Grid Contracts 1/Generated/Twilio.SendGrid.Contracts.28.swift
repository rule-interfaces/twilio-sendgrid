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
    public struct ScheduledSends: ScheduledSends.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ScheduledSendStatus]
            func create(
                _ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ScheduledSendStatus
            func list(
                batchId: String,
                _ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListBatchIdHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ScheduledSendStatus]
            func update(
                batchId: String,
                _ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update
            ) async throws(Twilio.SendGrid.Failure)
            func delete(batchId: String, _ headers: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.ListHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/scheduled_sends"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/scheduled_sends"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.ListBatchId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/scheduled_sends"
        \.batchId
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListBatchIdHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/scheduled_sends"
        \.batchId
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/user/scheduled_sends"
        \.batchId
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.ScheduledSends.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var batchId: String
        public var status: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create.Status

        public init(batchId: String, status: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create.Status) {
            self.batchId = batchId
            self.status = status
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    public struct ListBatchIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update.Status

        public init(status: TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pause": .pause
            case "cancel": .cancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pause: "pause"
        case .cancel: "cancel"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pause
        case cancel
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListBatchIdHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.ListBatchIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case pause
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.ScheduledSends.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
