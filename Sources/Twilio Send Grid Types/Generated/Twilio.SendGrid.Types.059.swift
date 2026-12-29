public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbRecipientCount200: Hashable, Sendable, JSON.Coded {
        public var recipientCount: Double

        public init(recipientCount: Double) {
            self.recipientCount = recipientCount
        }
    }
}
