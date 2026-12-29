public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedStatsClicksOpens: Hashable, Sendable, JSON.Coded {
        public var clicks: Int64?
        public var uniqueClicks: Int64?
        public var opens: Int64?
        public var uniqueOpens: Int64?

        public init(clicks: Int64? = nil, uniqueClicks: Int64? = nil, opens: Int64? = nil, uniqueOpens: Int64? = nil) {
            self.clicks = clicks
            self.uniqueClicks = uniqueClicks
            self.opens = opens
            self.uniqueOpens = uniqueOpens
        }
    }
}
