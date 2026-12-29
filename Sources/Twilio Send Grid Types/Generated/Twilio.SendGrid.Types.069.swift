public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailSettingsBouncePurge: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var softBounces: Int64?
        public var hardBounces: Int64?

        public init(enabled: Bool? = nil, softBounces: Int64? = nil, hardBounces: Int64? = nil) {
            self.enabled = enabled
            self.softBounces = softBounces
            self.hardBounces = hardBounces
        }
    }
}
