public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedStatsOpens: Hashable, Sendable, JSON.Coded {
        public var opens: Int64?
        public var uniqueOpens: Int64?

        public init(opens: Int64? = nil, uniqueOpens: Int64? = nil) {
            self.opens = opens
            self.uniqueOpens = uniqueOpens
        }
    }
}
