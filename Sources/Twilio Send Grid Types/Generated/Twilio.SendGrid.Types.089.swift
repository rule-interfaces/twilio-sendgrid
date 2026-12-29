public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatsAdvancedGlobalStats: Hashable, Sendable, JSON.Coded {
        public var clicks: Int64?
        public var uniqueClicks: Int64?
        public var opens: Int64?
        public var uniqueOpens: Int64?
        public var blocks: Int64?
        public var bounceDrops: Int64?
        public var bounces: Int64?
        public var deferred: Int64?
        public var delivered: Int64?
        public var invalidEmails: Int64?
        public var processed: Int64?
        public var requests: Int64?
        public var spamReportDrops: Int64?
        public var spamReports: Int64?
        public var unsubscribeDrops: Int64?
        public var unsubscribes: Int64?

        public init(
            clicks: Int64? = nil,
            uniqueClicks: Int64? = nil,
            opens: Int64? = nil,
            uniqueOpens: Int64? = nil,
            blocks: Int64? = nil,
            bounceDrops: Int64? = nil,
            bounces: Int64? = nil,
            deferred: Int64? = nil,
            delivered: Int64? = nil,
            invalidEmails: Int64? = nil,
            processed: Int64? = nil,
            requests: Int64? = nil,
            spamReportDrops: Int64? = nil,
            spamReports: Int64? = nil,
            unsubscribeDrops: Int64? = nil,
            unsubscribes: Int64? = nil
        ) {
            self.clicks = clicks
            self.uniqueClicks = uniqueClicks
            self.opens = opens
            self.uniqueOpens = uniqueOpens
            self.blocks = blocks
            self.bounceDrops = bounceDrops
            self.bounces = bounces
            self.deferred = deferred
            self.delivered = delivered
            self.invalidEmails = invalidEmails
            self.processed = processed
            self.requests = requests
            self.spamReportDrops = spamReportDrops
            self.spamReports = spamReports
            self.unsubscribeDrops = unsubscribeDrops
            self.unsubscribes = unsubscribes
        }
    }
}
