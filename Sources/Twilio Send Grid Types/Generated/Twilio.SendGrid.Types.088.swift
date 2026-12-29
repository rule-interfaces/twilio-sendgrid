public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedStatsMailboxProvider: Hashable, Sendable, JSON.Coded {
        public var blocks: Int64?
        public var bounces: Int64?
        public var deferred: Int64?
        public var delivered: Int64?
        public var drops: Int64?
        public var requests: Int64?
        public var processed: Int64?
        public var spamReports: Int64?

        public init(
            blocks: Int64? = nil,
            bounces: Int64? = nil,
            deferred: Int64? = nil,
            delivered: Int64? = nil,
            drops: Int64? = nil,
            requests: Int64? = nil,
            processed: Int64? = nil,
            spamReports: Int64? = nil
        ) {
            self.blocks = blocks
            self.bounces = bounces
            self.deferred = deferred
            self.delivered = delivered
            self.drops = drops
            self.requests = requests
            self.processed = processed
            self.spamReports = spamReports
        }
    }
}
