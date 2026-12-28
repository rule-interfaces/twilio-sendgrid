public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParseSetting: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var hostname: String?
        public var spamCheck: Bool?
        public var sendRaw: Bool?

        public init(url: String? = nil, hostname: String? = nil, spamCheck: Bool? = nil, sendRaw: Bool? = nil) {
            self.url = url
            self.hostname = hostname
            self.spamCheck = spamCheck
            self.sendRaw = sendRaw
        }
    }
}
