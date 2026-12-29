public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserStats: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [Twilio.SendGrid.SubuserStats.Stats]?

        public init(date: String? = nil, stats: [Twilio.SendGrid.SubuserStats.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension Twilio.SendGrid.SubuserStats.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var blocks: Int64?
        public var bounceDrops: Int64?
        public var bounces: Int64?
        public var clicks: Int64?
        public var deferred: Int64?
        public var delivered: Int64?
        public var invalidEmails: Int64?
        public var opens: Int64?
        public var processed: Int64?
        public var requests: Int64?
        public var spamReportDrops: Int64?
        public var spamReports: Int64?
        public var uniqueClicks: Int64?
        public var uniqueOpens: Int64?
        public var unsubscribeDrops: Int64?
        public var unsubscribes: Int64?

        public init(
            blocks: Int64? = nil,
            bounceDrops: Int64? = nil,
            bounces: Int64? = nil,
            clicks: Int64? = nil,
            deferred: Int64? = nil,
            delivered: Int64? = nil,
            invalidEmails: Int64? = nil,
            opens: Int64? = nil,
            processed: Int64? = nil,
            requests: Int64? = nil,
            spamReportDrops: Int64? = nil,
            spamReports: Int64? = nil,
            uniqueClicks: Int64? = nil,
            uniqueOpens: Int64? = nil,
            unsubscribeDrops: Int64? = nil,
            unsubscribes: Int64? = nil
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

extension Twilio.SendGrid.SubuserStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var metrics: Twilio.SendGrid.SubuserStats.Stats.Metrics?
        public var name: String?
        public var type: String?

        public init(firstName: String? = nil, lastName: String? = nil, metrics: Twilio.SendGrid.SubuserStats.Stats.Metrics? = nil, name: String? = nil, type: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.metrics = metrics
            self.name = name
            self.type = type
        }
    }
}
