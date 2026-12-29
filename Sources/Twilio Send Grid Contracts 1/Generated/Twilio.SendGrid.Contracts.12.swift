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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List]
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/domains/default"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?

        public init(domain: String? = nil) {
            self.domain = domain
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply {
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
        public var dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns
        public var subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Subusers]?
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
            dns: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns,
            subusers: [TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Subusers]? = nil,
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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns {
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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns {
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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns {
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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.MailCname
        public var dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.Dkim1
        public var dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.Dkim2

        public init(
            mailCname: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.MailCname,
            dkim1: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.Dkim1,
            dkim2: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List.Dns.Dkim2
        ) {
            self.mailCname = mailCname
            self.dkim1 = dkim1
            self.dkim2 = dkim2
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List {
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
