public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReverseDns: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var ip: String
        public var rdns: String
        public var users: [Twilio.SendGrid.ReverseDns.Users]
        public var domain: String
        public var valid: Bool
        public var legacy: Bool
        public var aRecord: Twilio.SendGrid.ReverseDns.ARecord
        public var subdomain: String?
        public var lastValidationAttemptAt: Int64?

        public init(
            id: Int64,
            ip: String,
            rdns: String,
            users: [Twilio.SendGrid.ReverseDns.Users],
            domain: String,
            valid: Bool,
            legacy: Bool,
            aRecord: Twilio.SendGrid.ReverseDns.ARecord,
            subdomain: String? = nil,
            lastValidationAttemptAt: Int64? = nil
        ) {
            self.id = id
            self.ip = ip
            self.rdns = rdns
            self.users = users
            self.domain = domain
            self.valid = valid
            self.legacy = legacy
            self.aRecord = aRecord
            self.subdomain = subdomain
            self.lastValidationAttemptAt = lastValidationAttemptAt
        }
    }
}

extension Twilio.SendGrid.ReverseDns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var userId: Int64

        public init(username: String, userId: Int64) {
            self.username = username
            self.userId = userId
        }
    }
}

extension Twilio.SendGrid.ReverseDns {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ARecord: Hashable, Sendable, JSON.Coded {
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
