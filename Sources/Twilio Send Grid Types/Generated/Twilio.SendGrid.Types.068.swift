public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailSettingsAddressWhitelabel200: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var list: [String]?

        public init(enabled: Bool? = nil, list: [String]? = nil) {
            self.enabled = enabled
            self.list = list
        }
    }
}
