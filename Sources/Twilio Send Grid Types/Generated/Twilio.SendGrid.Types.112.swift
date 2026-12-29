public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var bounceDrops: Int64
        public var bounces: Int64
        public var clicks: Int64
        public var delivered: Int64
        public var invalidEmails: Int64
        public var opens: Int64
        public var requests: Int64
        public var spamReportDrops: Int64
        public var spamReports: Int64
        public var uniqueClicks: Int64
        public var uniqueOpens: Int64
        public var unsubscribes: Int64

        public init(
            bounceDrops: Int64,
            bounces: Int64,
            clicks: Int64,
            delivered: Int64,
            invalidEmails: Int64,
            opens: Int64,
            requests: Int64,
            spamReportDrops: Int64,
            spamReports: Int64,
            uniqueClicks: Int64,
            uniqueOpens: Int64,
            unsubscribes: Int64
        ) {
            self.bounceDrops = bounceDrops
            self.bounces = bounces
            self.clicks = clicks
            self.delivered = delivered
            self.invalidEmails = invalidEmails
            self.opens = opens
            self.requests = requests
            self.spamReportDrops = spamReportDrops
            self.spamReports = spamReports
            self.uniqueClicks = uniqueClicks
            self.uniqueOpens = uniqueOpens
            self.unsubscribes = unsubscribes
        }
    }
}
