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

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Reply.List
            func create(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting
            func get(hostname: String, _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting
            func update(
                hostname: String,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting
            func delete(hostname: String, _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/parse/settings"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/webhooks/parse/settings"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/parse/settings"
        \.hostname
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/webhooks/parse/settings"
        \.hostname
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/user/webhooks/parse/settings"
        \.hostname
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var hostname: String?
        public var spamCheck: Bool?
        public var sendRaw: Bool?

        public init(url: String? = nil, hostname: String? = nil, spamCheck: Bool? = nil, sendRaw: Bool? = nil) {
            self.url = url
            self.hostname = hostname
            self.spamCheck = spamCheck
            self.sendRaw = sendRaw
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var hostname: String?
        public var spamCheck: Bool?
        public var sendRaw: Bool?

        public init(url: String? = nil, hostname: String? = nil, spamCheck: Bool? = nil, sendRaw: Bool? = nil) {
            self.url = url
            self.hostname = hostname
            self.spamCheck = spamCheck
            self.sendRaw = sendRaw
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.ParseSetting]?

        public init(result: [Twilio.SendGrid.ParseSetting]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
