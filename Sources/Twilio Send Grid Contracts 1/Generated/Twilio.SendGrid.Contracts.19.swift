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

extension TwilioSendGridContracts1.V3.Whitelabel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ReverseDns]
            func create(
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ReverseDns
            func get(id: String, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ReverseDns
            func delete(id: String, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func validate(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ValidateHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/ips"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/ips"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/ips"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/whitelabel/ips"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/ips"
        \.id
        "validate"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ValidateHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var ip: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, ip: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var domain: String
        public var subdomain: String?

        public init(ip: String, domain: String, subdomain: String? = nil) {
            self.ip = ip
            self.domain = domain
            self.subdomain = subdomain
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request {
    public struct ValidateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var valid: Bool
        public var validationResults: TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate.ValidationResults

        public init(id: Int64, valid: Bool, validationResults: TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate.ValidationResults) {
            self.id = id
            self.valid = valid
            self.validationResults = validationResults
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ValidateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ValidateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ARecord: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var reason: String?

        public init(valid: Bool, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationResults: Hashable, Sendable, JSON.Coded {
        public var aRecord: TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate.ValidationResults.ARecord?

        public init(aRecord: TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate.ValidationResults.ARecord? = nil) {
            self.aRecord = aRecord
        }
    }
}
