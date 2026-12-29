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

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signed: Signed.Interface, Sendable {
        public protocol Interface {
            func get(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply.Get
            func update(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply.Update
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/event/settings/signed"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/webhooks/event/settings/signed"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var publicKey: String?

        public init(id: String? = nil, publicKey: String? = nil) {
            self.id = id
            self.publicKey = publicKey
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var publicKey: String?

        public init(id: String? = nil, publicKey: String? = nil) {
            self.id = id
            self.publicKey = publicKey
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
