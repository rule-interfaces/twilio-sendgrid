public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbRecipientResponse201: Hashable, Sendable, JSON.Coded {
        public var errorCount: Double
        public var newCount: Double
        public var persistedRecipients: [String]
        public var updatedCount: Double
        public var errorIndices: [Double]?
        public var errors: [Twilio.SendGrid.ContactdbRecipientResponse201.Errors]?

        public init(
            errorCount: Double,
            newCount: Double,
            persistedRecipients: [String],
            updatedCount: Double,
            errorIndices: [Double]? = nil,
            errors: [Twilio.SendGrid.ContactdbRecipientResponse201.Errors]? = nil
        ) {
            self.errorCount = errorCount
            self.newCount = newCount
            self.persistedRecipients = persistedRecipients
            self.updatedCount = updatedCount
            self.errorIndices = errorIndices
            self.errors = errors
        }
    }
}

extension Twilio.SendGrid.ContactdbRecipientResponse201 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var errorIndices: [Double]?

        public init(message: String? = nil, errorIndices: [Double]? = nil) {
            self.message = message
            self.errorIndices = errorIndices
        }
    }
}
