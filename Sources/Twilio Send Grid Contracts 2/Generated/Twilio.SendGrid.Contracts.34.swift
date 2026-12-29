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
    public struct Whitelist: Whitelist.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx
            func create(
                _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx
            func delete(
                _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2,
                _ request: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure)
            func get(ruleId: String, _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx
            func delete(ruleId: String, _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteRuleIdHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/access_settings/whitelist"
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/access_settings/whitelist"
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteHeaders: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/access_settings/whitelist"
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/access_settings/whitelist"
        \.ruleId
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.DeleteRuleId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/access_settings/whitelist"
        \.ruleId
        HTTP.Header.record(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteRuleIdHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ips: [TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create.Ips]

        public init(ips: [TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create.Ips]) {
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    public struct DeleteHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHeaders: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]?

        public init(ids: [Int64]? = nil) {
            self.ids = ids
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request {
    public struct DeleteRuleIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var ip: String

        public init(ip: String) {
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2 {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteRuleIdHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteRuleIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
