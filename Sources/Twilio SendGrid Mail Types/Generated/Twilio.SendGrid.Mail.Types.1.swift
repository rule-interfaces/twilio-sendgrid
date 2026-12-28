public import JSON
public import JSON_Macros

extension Twilio.SendGrid.Mail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailBatchResponse: Hashable, Sendable, JSON.Coded {
        public var batchId: String?

        public init(batchId: String? = nil) {
            self.batchId = batchId
        }
    }
}
