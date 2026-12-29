public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAccessManagement2xx: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.IpAccessManagement2xx.Result]?

        public init(result: [Twilio.SendGrid.IpAccessManagement2xx.Result]? = nil) {
            self.result = result
        }
    }
}

extension Twilio.SendGrid.IpAccessManagement2xx {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var ip: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(id: Int64? = nil, ip: String? = nil, createdAt: Int64? = nil, updatedAt: Int64? = nil) {
            self.id = id
            self.ip = ip
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
