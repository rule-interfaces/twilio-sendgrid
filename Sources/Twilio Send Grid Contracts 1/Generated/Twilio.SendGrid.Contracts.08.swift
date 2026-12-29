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

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts1.V3.ApiKeys.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.List
            func create(
                _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.ApiKeys.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.Create
            func get(apiKeyId: String, _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.Get
            func replace(
                apiKeyId: String,
                _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.ReplaceHeaders,
                _ request: TwilioSendGridContracts1.V3.ApiKeys.Request.Replace
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ApiKeyResponse
            func update(
                apiKeyId: String,
                _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.ApiKeys.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ApiKeyResponse
            func delete(apiKeyId: String, _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/api_keys"
        HTTP.Query.form(TwilioSendGridContracts1.V3.ApiKeys.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/api_keys"
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.ApiKeys.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/api_keys"
        \.apiKeyId
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/api_keys"
        \.apiKeyId
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.ReplaceHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.ApiKeys.Request.Replace.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/api_keys"
        \.apiKeyId
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.ApiKeys.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/api_keys"
        \.apiKeyId
        HTTP.Header.record(TwilioSendGridContracts1.V3.ApiKeys.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scopes: [String]?

        public init(name: String, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scopes: [String]?

        public init(name: String, scopes: [String]? = nil) {
            self.name = name
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.ApiKeyResponse]?

        public init(result: [Twilio.SendGrid.ApiKeyResponse]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?
        public var apiKeyId: String?
        public var name: String?
        public var scopes: [String]?

        public init(apiKey: String? = nil, apiKeyId: String? = nil, name: String? = nil, scopes: [String]? = nil) {
            self.apiKey = apiKey
            self.apiKeyId = apiKeyId
            self.name = name
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.ApiKeyScopesResponse]?

        public init(result: [Twilio.SendGrid.ApiKeyScopesResponse]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.ReplaceHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.ApiKeys.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
