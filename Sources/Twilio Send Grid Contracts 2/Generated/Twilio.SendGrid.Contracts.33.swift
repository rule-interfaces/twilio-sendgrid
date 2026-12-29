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

extension TwilioSendGridContracts2.V3.AccessSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListQuery,
                _ headers: TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/access_settings/activity"
        HTTP.Query.form(TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply.List.Result]

        public init(result: [TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply.List.Result]) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Activity.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool
        public var authMethod: String
        public var firstAt: Int64
        public var ip: String
        public var lastAt: Int64
        public var location: String

        public init(allowed: Bool, authMethod: String, firstAt: Int64, ip: String, lastAt: Int64, location: String) {
            self.allowed = allowed
            self.authMethod = authMethod
            self.firstAt = firstAt
            self.ip = ip
            self.lastAt = lastAt
            self.location = location
        }
    }
}
