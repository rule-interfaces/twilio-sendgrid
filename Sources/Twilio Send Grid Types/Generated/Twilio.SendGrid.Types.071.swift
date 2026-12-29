public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailSettingsForwardBounce: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var enabled: Bool?

        public init(email: String? = nil, enabled: Bool? = nil) {
            self.email = email
            self.enabled = enabled
        }
    }
}
