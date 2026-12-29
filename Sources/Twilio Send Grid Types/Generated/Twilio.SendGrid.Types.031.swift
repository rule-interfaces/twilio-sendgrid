public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactImport: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        public var jobType: String?
        public var results: Twilio.SendGrid.ContactImport.Results?
        public var startedAt: String?
        public var finishedAt: String?

        public init(id: String? = nil, status: String? = nil, jobType: String? = nil, results: Twilio.SendGrid.ContactImport.Results? = nil, startedAt: String? = nil, finishedAt: String? = nil) {
            self.id = id
            self.status = status
            self.jobType = jobType
            self.results = results
            self.startedAt = startedAt
            self.finishedAt = finishedAt
        }
    }
}

extension Twilio.SendGrid.ContactImport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var requestedCount: Double?
        public var createdCount: Double?
        public var updatedCount: Double?
        public var deletedCount: Double?
        public var erroredCount: Double?
        public var errorsUrl: String?

        public init(requestedCount: Double? = nil, createdCount: Double? = nil, updatedCount: Double? = nil, deletedCount: Double? = nil, erroredCount: Double? = nil, errorsUrl: String? = nil) {
            self.requestedCount = requestedCount
            self.createdCount = createdCount
            self.updatedCount = updatedCount
            self.deletedCount = deletedCount
            self.erroredCount = erroredCount
            self.errorsUrl = errorsUrl
        }
    }
}
