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
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetQuery,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookAllResponse
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/event/settings/all"
        HTTP.Query.form(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
