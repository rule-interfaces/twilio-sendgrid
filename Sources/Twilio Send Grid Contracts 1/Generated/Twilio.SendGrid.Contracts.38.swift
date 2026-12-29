import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.User.Webhooks.Event {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.Create
            ) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/webhooks/event/test"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var id: String?
        public var oauthClientId: String?
        public var oauthClientSecret: String?
        public var oauthTokenUrl: String?

        public init(url: String, id: String? = nil, oauthClientId: String? = nil, oauthClientSecret: String? = nil, oauthTokenUrl: String? = nil) {
            self.url = url
            self.id = id
            self.oauthClientId = oauthClientId
            self.oauthClientSecret = oauthClientSecret
            self.oauthTokenUrl = oauthTokenUrl
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Event.Test.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
