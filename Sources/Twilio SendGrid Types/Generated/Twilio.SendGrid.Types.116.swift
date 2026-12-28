public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeqMetrics: Hashable, Sendable, JSON.Coded {
        public var engagementRecency: Double
        public var openRate: Double
        public var bounceClassification: Double
        public var bounceRate: Double
        public var spamRate: Double

        public init(engagementRecency: Double, openRate: Double, bounceClassification: Double, bounceRate: Double, spamRate: Double) {
            self.engagementRecency = engagementRecency
            self.openRate = openRate
            self.bounceClassification = bounceClassification
            self.bounceRate = bounceRate
            self.spamRate = spamRate
        }
    }
}
