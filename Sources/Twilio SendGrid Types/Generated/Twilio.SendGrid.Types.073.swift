public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailSettingsTemplate200: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var htmlContent: String?

        public init(enabled: Bool? = nil, htmlContent: String? = nil) {
            self.enabled = enabled
            self.htmlContent = htmlContent
        }
    }
}
