public import Coder
import Coder_Macros
public import Domain
public import Form
import Form_Domain
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Whitelabel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var ips: TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips { get }
            var `default`: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default { get }
            var subuser: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser { get }
            func list(
                _ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List]
            func create(
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomain
            func validate(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ValidateHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate
            func get(id: String, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomain
            func update(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update]
            func delete(id: String, _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func subuserAdd(id: String, _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.SubuserAdd) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/domains"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/domains"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/domains"
        \.id
        "validate"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ValidateHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/whitelabel/domains/default", "v3/whitelabel/domains/subuser")
        "v3/whitelabel/domains"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/whitelabel/domains"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v3/whitelabel/domains/subuser")
        "v3/whitelabel/domains"
        \.id
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.SubuserAdd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/domains"
        \.id
        "subuser:add"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.SubuserAdd.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var excludeSubusers: Bool?
        public var username: String?
        public var domain: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, excludeSubusers: Bool? = nil, username: String? = nil, domain: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.excludeSubusers = excludeSubusers
            self.username = username
            self.domain = domain
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var subdomain: String?
        public var username: String?
        public var ips: [String]?
        public var customSpf: Bool?
        public var `default`: Bool?
        public var automaticSecurity: Bool?
        public var customDkimSelector: String?
        public var region: String?

        public init(
            domain: String,
            subdomain: String? = nil,
            username: String? = nil,
            ips: [String]? = nil,
            customSpf: Bool? = nil,
            default: Bool? = nil,
            automaticSecurity: Bool? = nil,
            customDkimSelector: String? = nil,
            region: String? = nil
        ) {
            self.domain = domain
            self.subdomain = subdomain
            self.username = username
            self.ips = ips
            self.customSpf = customSpf
            self.`default` = `default`
            self.automaticSecurity = automaticSecurity
            self.customDkimSelector = customDkimSelector
            self.region = region
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct ValidateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var customSpf: Bool?

        public init(default: Bool? = nil, customSpf: Bool? = nil) {
            self.`default` = `default`
            self.customSpf = customSpf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserAdd: Hashable, Sendable, JSON.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var userId: Double
        public var subdomain: String
        public var domain: String
        public var username: String
        public var ips: [String]
        public var customSpf: Bool
        public var `default`: Bool
        public var legacy: Bool
        public var automaticSecurity: Bool
        public var valid: Bool
        public var dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns
        public var subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Subusers]?
        public var lastValidationAttemptAt: Int64?

        public init(
            id: Double,
            userId: Double,
            subdomain: String,
            domain: String,
            username: String,
            ips: [String],
            customSpf: Bool,
            default: Bool,
            legacy: Bool,
            automaticSecurity: Bool,
            valid: Bool,
            dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns,
            subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Subusers]? = nil,
            lastValidationAttemptAt: Int64? = nil
        ) {
            self.id = id
            self.userId = userId
            self.subdomain = subdomain
            self.domain = domain
            self.username = username
            self.ips = ips
            self.customSpf = customSpf
            self.`default` = `default`
            self.legacy = legacy
            self.automaticSecurity = automaticSecurity
            self.valid = valid
            self.dns = dns
            self.subusers = subusers
            self.lastValidationAttemptAt = lastValidationAttemptAt
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var valid: Bool?
        public var validationResults: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults?

        public init(id: Int64? = nil, valid: Bool? = nil, validationResults: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults? = nil) {
            self.id = id
            self.valid = valid
            self.validationResults = validationResults
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Double
        public var userId: Double
        public var subdomain: String
        public var domain: String
        public var username: String
        public var ips: [String]
        public var customSpf: Bool
        public var `default`: Bool
        public var legacy: Bool
        public var automaticSecurity: Bool
        public var valid: Bool
        public var dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns
        public var subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Subusers]?
        public var lastValidationAttemptAt: Int64?

        public init(
            id: Double,
            userId: Double,
            subdomain: String,
            domain: String,
            username: String,
            ips: [String],
            customSpf: Bool,
            default: Bool,
            legacy: Bool,
            automaticSecurity: Bool,
            valid: Bool,
            dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns,
            subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Subusers]? = nil,
            lastValidationAttemptAt: Int64? = nil
        ) {
            self.id = id
            self.userId = userId
            self.subdomain = subdomain
            self.domain = domain
            self.username = username
            self.ips = ips
            self.customSpf = customSpf
            self.`default` = `default`
            self.legacy = legacy
            self.automaticSecurity = automaticSecurity
            self.valid = valid
            self.dns = dns
            self.subusers = subusers
            self.lastValidationAttemptAt = lastValidationAttemptAt
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: Coder::Coder.Text<Domain::Domain>
        public var data: String

        public init(valid: Bool, type: String, host: Coder::Coder.Text<Domain::Domain>, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim1: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: String
        public var data: String

        public init(valid: Bool, type: String, host: String, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim2: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: String
        public var data: String

        public init(valid: Bool, type: String, host: String, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.MailCname
        public var dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.Dkim1
        public var dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.Dkim2

        public init(
            mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.MailCname,
            dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.Dkim1,
            dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List.Dns.Dkim2
        ) {
            self.mailCname = mailCname
            self.dkim1 = dkim1
            self.dkim2 = dkim2
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subusers: Hashable, Sendable, JSON.Coded {
        public var userId: Int64?
        public var username: String?

        public init(userId: Int64? = nil, username: String? = nil) {
            self.userId = userId
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ValidateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ValidateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?
        public var reason: String?

        public init(valid: Bool? = nil, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim1: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?
        public var reason: String?

        public init(valid: Bool? = nil, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim2: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?
        public var reason: String?

        public init(valid: Bool? = nil, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spf: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?
        public var reason: String?

        public init(valid: Bool? = nil, reason: String? = nil) {
            self.valid = valid
            self.reason = reason
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationResults: Hashable, Sendable, JSON.Coded {
        public var mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.MailCname?
        public var dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Dkim1?
        public var dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Dkim2?
        public var spf: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Spf?

        public init(
            mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.MailCname? = nil,
            dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Dkim1? = nil,
            dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Dkim2? = nil,
            spf: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate.ValidationResults.Spf? = nil
        ) {
            self.mailCname = mailCname
            self.dkim1 = dkim1
            self.dkim2 = dkim2
            self.spf = spf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: Coder::Coder.Text<Domain::Domain>
        public var data: String

        public init(valid: Bool, type: String, host: Coder::Coder.Text<Domain::Domain>, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim1: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: String
        public var data: String

        public init(valid: Bool, type: String, host: String, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim2: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: String
        public var host: String
        public var data: String

        public init(valid: Bool, type: String, host: String, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.MailCname
        public var dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.Dkim1
        public var dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.Dkim2

        public init(
            mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.MailCname,
            dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.Dkim1,
            dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update.Dns.Dkim2
        ) {
            self.mailCname = mailCname
            self.dkim1 = dkim1
            self.dkim2 = dkim2
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subusers: Hashable, Sendable, JSON.Coded {
        public var userId: Int64?
        public var username: String?

        public init(userId: Int64? = nil, username: String? = nil) {
            self.userId = userId
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
