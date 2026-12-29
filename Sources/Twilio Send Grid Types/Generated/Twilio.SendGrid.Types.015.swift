public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkBranding200: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var domain: String
        public var username: String
        public var userId: Int64
        public var `default`: Bool
        public var valid: Bool
        public var legacy: Bool
        public var dns: Twilio.SendGrid.LinkBranding200.Dns
        public var subdomain: String?

        public init(id: Int64, domain: String, username: String, userId: Int64, default: Bool, valid: Bool, legacy: Bool, dns: Twilio.SendGrid.LinkBranding200.Dns, subdomain: String? = nil) {
            self.id = id
            self.domain = domain
            self.username = username
            self.userId = userId
            self.`default` = `default`
            self.valid = valid
            self.legacy = legacy
            self.dns = dns
            self.subdomain = subdomain
        }
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns.DomainCname.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cname": .cname
            case "txt": .txt
            case "mx": .mx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "cname"
        case .txt: "txt"
        case .mx: "mx"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns.DomainCname {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case txt
        case mx
        case other(String)
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns.OwnerCname.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cname": .cname
            case "txt": .txt
            case "mx": .mx
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "cname"
        case .txt: "txt"
        case .mx: "mx"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns.OwnerCname {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case txt
        case mx
        case other(String)
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var type: Twilio.SendGrid.LinkBranding200.Dns.DomainCname.TypeValue
        public var host: String
        public var data: String

        public init(valid: Bool, type: Twilio.SendGrid.LinkBranding200.Dns.DomainCname.TypeValue, host: String, data: String) {
            self.valid = valid
            self.type = type
            self.host = host
            self.data = data
        }
    }
}

extension Twilio.SendGrid.LinkBranding200.Dns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerCname: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var host: String
        public var data: String
        public var type: Twilio.SendGrid.LinkBranding200.Dns.OwnerCname.TypeValue?

        public init(valid: Bool, host: String, data: String, type: Twilio.SendGrid.LinkBranding200.Dns.OwnerCname.TypeValue? = nil) {
            self.valid = valid
            self.host = host
            self.data = data
            self.type = type
        }
    }
}

extension Twilio.SendGrid.LinkBranding200 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dns: Hashable, Sendable, JSON.Coded {
        public var domainCname: Twilio.SendGrid.LinkBranding200.Dns.DomainCname
        public var ownerCname: Twilio.SendGrid.LinkBranding200.Dns.OwnerCname?

        public init(domainCname: Twilio.SendGrid.LinkBranding200.Dns.DomainCname, ownerCname: Twilio.SendGrid.LinkBranding200.Dns.OwnerCname? = nil) {
            self.domainCname = domainCname
            self.ownerCname = ownerCname
        }
    }
}
