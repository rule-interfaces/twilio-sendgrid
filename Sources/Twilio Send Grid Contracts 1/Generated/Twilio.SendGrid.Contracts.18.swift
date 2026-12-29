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
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            var `default`: TwilioSendGridContracts1.V3.Whitelabel.Links.Default { get }
            var subuser: TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser { get }
            func list(
                _ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.LinkBranding200]
            func create(
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
            func get(id: Int64, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
            func update(
                id: Int64,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
            func delete(id: Int64, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func validate(
                id: Int64,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ValidateHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate
            func subuserId(id: Int64, _ request: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.SubuserId) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/links"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/links"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/whitelabel/links/default", "v3/whitelabel/links/subuser")
        "v3/whitelabel/links"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/whitelabel/links"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/whitelabel/links/subuser")
        "v3/whitelabel/links"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/links"
        \.id
        "validate"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ValidateHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.SubuserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/links"
        \.id
        "subuser"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Links.Request.SubuserId.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?

        public init(limit: Int64? = nil) {
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var subdomain: String?
        public var `default`: Bool?
        public var region: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create.Region?

        public init(domain: String, subdomain: String? = nil, default: Bool? = nil, region: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create.Region? = nil) {
            self.domain = domain
            self.subdomain = subdomain
            self.`default` = `default`
            self.region = region
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?

        public init(default: Bool? = nil) {
            self.`default` = `default`
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    public struct ValidateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserId: Hashable, Sendable, JSON.Coded {
        public var username: String?

        public init(username: String? = nil) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var valid: Bool
        public var validationResults: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults

        public init(id: Int64, valid: Bool, validationResults: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults) {
            self.id = id
            self.valid = valid
            self.validationResults = validationResults
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ValidateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ValidateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var reason: String?

        public init(valid: Bool, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var reason: String?

        public init(valid: Bool, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationResults: Hashable, Sendable, JSON.Coded {
        public var domainCname: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults.DomainCname
        public var ownerCname: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults.OwnerCname?

        public init(
            domainCname: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults.DomainCname,
            ownerCname: TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate.ValidationResults.OwnerCname? = nil
        ) {
            self.domainCname = domainCname
            self.ownerCname = ownerCname
        }
    }
}
