public import Coder
public import Domain
public import JSON
import JSON_Domain
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatedDomain: Hashable, Sendable, JSON.Coded {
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
        public var dns: Twilio.SendGrid.AuthenticatedDomain.Dns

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
            dns: Twilio.SendGrid.AuthenticatedDomain.Dns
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
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomain.Dns {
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

extension Twilio.SendGrid.AuthenticatedDomain.Dns {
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

extension Twilio.SendGrid.AuthenticatedDomain.Dns {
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

extension Twilio.SendGrid.AuthenticatedDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var mailCname: Twilio.SendGrid.AuthenticatedDomain.Dns.MailCname
        public var dkim1: Twilio.SendGrid.AuthenticatedDomain.Dns.Dkim1
        public var dkim2: Twilio.SendGrid.AuthenticatedDomain.Dns.Dkim2

        public init(mailCname: Twilio.SendGrid.AuthenticatedDomain.Dns.MailCname, dkim1: Twilio.SendGrid.AuthenticatedDomain.Dns.Dkim1, dkim2: Twilio.SendGrid.AuthenticatedDomain.Dns.Dkim2) {
            self.mailCname = mailCname
            self.dkim1 = dkim1
            self.dkim2 = dkim2
        }
    }
}
