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

extension TwilioSendGridContracts1.V3.User.Webhooks.Event {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var all: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All { get }
            var signed: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed { get }
            func create(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookUnsignedResponse
            func get(
                id: String,
                _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetQuery,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookNoDatesResponse
            func update(
                id: String,
                _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateQuery,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookUnsignedResponse
            func delete(id: String, _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/webhooks/event/settings"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/user/webhooks/event/settings/all")
        "v3/user/webhooks/event/settings"
        \.id
        HTTP.Query.form(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/webhooks/event/settings"
        \.id
        HTTP.Query.form(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/user/webhooks/event/settings"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var enabled: Bool?
        public var groupResubscribe: Bool?
        public var delivered: Bool?
        public var groupUnsubscribe: Bool?
        public var spamReport: Bool?
        public var bounce: Bool?
        public var deferred: Bool?
        public var unsubscribe: Bool?
        public var processed: Bool?
        public var open: Bool?
        public var click: Bool?
        public var dropped: Bool?
        public var friendlyName: String?
        public var oauthClientId: String?
        public var oauthClientSecret: String?
        public var oauthTokenUrl: String?

        public init(
            url: String,
            enabled: Bool? = nil,
            groupResubscribe: Bool? = nil,
            delivered: Bool? = nil,
            groupUnsubscribe: Bool? = nil,
            spamReport: Bool? = nil,
            bounce: Bool? = nil,
            deferred: Bool? = nil,
            unsubscribe: Bool? = nil,
            processed: Bool? = nil,
            open: Bool? = nil,
            click: Bool? = nil,
            dropped: Bool? = nil,
            friendlyName: String? = nil,
            oauthClientId: String? = nil,
            oauthClientSecret: String? = nil,
            oauthTokenUrl: String? = nil
        ) {
            self.url = url
            self.enabled = enabled
            self.groupResubscribe = groupResubscribe
            self.delivered = delivered
            self.groupUnsubscribe = groupUnsubscribe
            self.spamReport = spamReport
            self.bounce = bounce
            self.deferred = deferred
            self.unsubscribe = unsubscribe
            self.processed = processed
            self.open = open
            self.click = click
            self.dropped = dropped
            self.friendlyName = friendlyName
            self.oauthClientId = oauthClientId
            self.oauthClientSecret = oauthClientSecret
            self.oauthTokenUrl = oauthTokenUrl
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var enabled: Bool?
        public var groupResubscribe: Bool?
        public var delivered: Bool?
        public var groupUnsubscribe: Bool?
        public var spamReport: Bool?
        public var bounce: Bool?
        public var deferred: Bool?
        public var unsubscribe: Bool?
        public var processed: Bool?
        public var open: Bool?
        public var click: Bool?
        public var dropped: Bool?
        public var friendlyName: String?
        public var oauthClientId: String?
        public var oauthClientSecret: String?
        public var oauthTokenUrl: String?

        public init(
            url: String,
            enabled: Bool? = nil,
            groupResubscribe: Bool? = nil,
            delivered: Bool? = nil,
            groupUnsubscribe: Bool? = nil,
            spamReport: Bool? = nil,
            bounce: Bool? = nil,
            deferred: Bool? = nil,
            unsubscribe: Bool? = nil,
            processed: Bool? = nil,
            open: Bool? = nil,
            click: Bool? = nil,
            dropped: Bool? = nil,
            friendlyName: String? = nil,
            oauthClientId: String? = nil,
            oauthClientSecret: String? = nil,
            oauthTokenUrl: String? = nil
        ) {
            self.url = url
            self.enabled = enabled
            self.groupResubscribe = groupResubscribe
            self.delivered = delivered
            self.groupUnsubscribe = groupUnsubscribe
            self.spamReport = spamReport
            self.bounce = bounce
            self.deferred = deferred
            self.unsubscribe = unsubscribe
            self.processed = processed
            self.open = open
            self.click = click
            self.dropped = dropped
            self.friendlyName = friendlyName
            self.oauthClientId = oauthClientId
            self.oauthClientSecret = oauthClientSecret
            self.oauthTokenUrl = oauthTokenUrl
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
