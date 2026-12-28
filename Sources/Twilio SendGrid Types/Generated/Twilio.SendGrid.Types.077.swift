public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientsDataErasureJobId: Hashable, Sendable, JSON.Coded {
        public var jobId: String

        public init(jobId: String) {
            self.jobId = jobId
        }
    }
}
