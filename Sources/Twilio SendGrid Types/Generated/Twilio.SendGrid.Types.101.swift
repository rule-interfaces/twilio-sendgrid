public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickTracking: Hashable, Sendable, JSON.Coded {
        public var enableText: Bool
        public var enabled: Bool

        public init(enableText: Bool, enabled: Bool) {
            self.enableText = enableText
            self.enabled = enabled
        }
    }
}
