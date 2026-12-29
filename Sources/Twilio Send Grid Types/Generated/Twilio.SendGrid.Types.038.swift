public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentRefresh202: Hashable, Sendable, JSON.Coded {
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}
