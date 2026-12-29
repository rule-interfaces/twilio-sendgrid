public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeqScore: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var username: String?
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var score: Double?
        public var metrics: Twilio.SendGrid.SeqMetrics?

        public init(userId: String, username: String? = nil, date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil, score: Double? = nil, metrics: Twilio.SendGrid.SeqMetrics? = nil) {
            self.userId = userId
            self.username = username
            self.date = date
            self.score = score
            self.metrics = metrics
        }
    }
}
