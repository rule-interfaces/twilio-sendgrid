public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentStatusResponse: Hashable, Sendable, JSON.Coded {
        public var queryValidation: String
        public var errorMessage: String?

        public init(queryValidation: String, errorMessage: String? = nil) {
            self.queryValidation = queryValidation
            self.errorMessage = errorMessage
        }
    }
}
