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

extension TwilioSendGridContracts1.V3.User.Webhooks.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func list(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List
            func create(
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create
            func get(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get
            func update(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update
            func delete(
                id: String,
                _ query: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteQuery,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Delete
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/security/policies"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/user/webhooks/security/policies"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/security/policies"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/webhooks/security/policies"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/user/webhooks/security/policies"
        \.id
        HTTP.Query.form(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create.Oauth?
        public var signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create.Signature?

        public init(
            name: String? = nil,
            oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create.Oauth? = nil,
            signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create.Signature? = nil
        ) {
            self.name = name
            self.oauth = oauth
            self.signature = signature
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Oauth?
        public var signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Signature?

        public init(
            name: String? = nil,
            oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Oauth? = nil,
            signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Signature? = nil
        ) {
            self.name = name
            self.oauth = oauth
            self.signature = signature
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var policies: [TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies]?

        public init(policies: [TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies]? = nil) {
            self.policies = policies
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy?

        public init(policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy? = nil) {
            self.policy = policy
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy?

        public init(policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy? = nil) {
            self.policy = policy
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update.Policy?

        public init(policy: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update.Policy? = nil) {
            self.policy = policy
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var policy: String?

        public init(policy: String? = nil) {
            self.policy = policy
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies.Oauth?
        public var signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies.Signature?

        public init(
            id: String? = nil,
            name: String? = nil,
            oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies.Oauth? = nil,
            signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.List.Policies.Signature? = nil
        ) {
            self.id = id
            self.name = name
            self.oauth = oauth
            self.signature = signature
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, clientSecret: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy.Oauth?
        public var signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy.Signature?

        public init(
            id: String? = nil,
            name: String? = nil,
            oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy.Oauth? = nil,
            signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Create.Policy.Signature? = nil
        ) {
            self.id = id
            self.name = name
            self.oauth = oauth
            self.signature = signature
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        public var publicKey: String?

        public init(publicKey: String? = nil) {
            self.publicKey = publicKey
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy.Oauth?
        public var signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy.Signature?

        public init(
            id: String? = nil,
            name: String? = nil,
            oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy.Oauth? = nil,
            signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get.Policy.Signature? = nil
        ) {
            self.id = id
            self.name = name
            self.oauth = oauth
            self.signature = signature
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, clientSecret: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signature: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var tokenUrl: String?
        public var scopes: [String]?

        public init(clientId: String? = nil, tokenUrl: String? = nil, scopes: [String]? = nil) {
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update.Policy.Oauth?

        public init(id: String? = nil, name: String? = nil, oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update.Policy.Oauth? = nil) {
            self.id = id
            self.name = name
            self.oauth = oauth
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
