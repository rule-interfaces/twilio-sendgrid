public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryStats: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var stats: [Twilio.SendGrid.CategoryStats.Stats]?

        public init(date: String, stats: [Twilio.SendGrid.CategoryStats.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension Twilio.SendGrid.CategoryStats.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var blocks: Int64
        public var bounceDrops: Int64
        public var bounces: Int64
        public var clicks: Int64
        public var deferred: Int64
        public var delivered: Int64
        public var invalidEmails: Int64
        public var opens: Int64
        public var processed: Int64
        public var requests: Int64
        public var spamReportDrops: Int64
        public var spamReports: Int64
        public var uniqueClicks: Int64
        public var uniqueOpens: Int64
        public var unsubscribeDrops: Int64
        public var unsubscribes: Int64

        public init(
            blocks: Int64,
            bounceDrops: Int64,
            bounces: Int64,
            clicks: Int64,
            deferred: Int64,
            delivered: Int64,
            invalidEmails: Int64,
            opens: Int64,
            processed: Int64,
            requests: Int64,
            spamReportDrops: Int64,
            spamReports: Int64,
            uniqueClicks: Int64,
            uniqueOpens: Int64,
            unsubscribeDrops: Int64,
            unsubscribes: Int64
        ) {
            self.blocks = blocks
            self.bounceDrops = bounceDrops
            self.bounces = bounces
            self.clicks = clicks
            self.deferred = deferred
            self.delivered = delivered
            self.invalidEmails = invalidEmails
            self.opens = opens
            self.processed = processed
            self.requests = requests
            self.spamReportDrops = spamReportDrops
            self.spamReports = spamReports
            self.uniqueClicks = uniqueClicks
            self.uniqueOpens = uniqueOpens
            self.unsubscribeDrops = unsubscribeDrops
            self.unsubscribes = unsubscribes
        }
    }
}

extension Twilio.SendGrid.CategoryStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metrics: Twilio.SendGrid.CategoryStats.Stats.Metrics?
        public var name: String?

        public init(type: String, metrics: Twilio.SendGrid.CategoryStats.Stats.Metrics? = nil, name: String? = nil) {
            self.type = type
            self.metrics = metrics
            self.name = name
        }
    }
}
