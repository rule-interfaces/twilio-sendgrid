public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticatedDomainSpf: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var domain: String
        public var username: String
        public var userId: Int64
        public var ips: [JSON]
        public var customSpf: Bool
        public var `default`: Bool
        public var legacy: Bool
        public var automaticSecurity: Bool
        public var valid: Bool
        public var dns: Twilio.SendGrid.AuthenticatedDomainSpf.Dns
        public var subdomain: String?

        public init(
            id: Int64,
            domain: String,
            username: String,
            userId: Int64,
            ips: [JSON],
            customSpf: Bool,
            default: Bool,
            legacy: Bool,
            automaticSecurity: Bool,
            valid: Bool,
            dns: Twilio.SendGrid.AuthenticatedDomainSpf.Dns,
            subdomain: String? = nil
        ) {
            self.id = id
            self.domain = domain
            self.username = username
            self.userId = userId
            self.ips = ips
            self.customSpf = customSpf
            self.`default` = `default`
            self.legacy = legacy
            self.automaticSecurity = automaticSecurity
            self.valid = valid
            self.dns = dns
            self.subdomain = subdomain
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomainSpf.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailServer: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var type: String
        public var data: String
        public var valid: Bool

        public init(host: String, type: String, data: String, valid: Bool) {
            self.host = host
            self.type = type
            self.data = data
            self.valid = valid
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomainSpf.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubdomainSpf: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var type: String
        public var data: String
        public var valid: Bool

        public init(host: String, type: String, data: String, valid: Bool) {
            self.host = host
            self.type = type
            self.data = data
            self.valid = valid
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomainSpf.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainSpf: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var type: String
        public var data: String
        public var valid: Bool

        public init(host: String, type: String, data: String, valid: Bool) {
            self.host = host
            self.type = type
            self.data = data
            self.valid = valid
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomainSpf.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dkim: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var type: String
        public var data: String
        public var valid: Bool

        public init(host: String, type: String, data: String, valid: Bool) {
            self.host = host
            self.type = type
            self.data = data
            self.valid = valid
        }
    }
}

extension Twilio.SendGrid.AuthenticatedDomainSpf {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var mailServer: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.MailServer
        public var subdomainSpf: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.SubdomainSpf
        public var domainSpf: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.DomainSpf
        public var dkim: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.Dkim

        public init(
            mailServer: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.MailServer,
            subdomainSpf: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.SubdomainSpf,
            domainSpf: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.DomainSpf,
            dkim: Twilio.SendGrid.AuthenticatedDomainSpf.Dns.Dkim
        ) {
            self.mailServer = mailServer
            self.subdomainSpf = subdomainSpf
            self.domainSpf = domainSpf
            self.dkim = dkim
        }
    }
}
