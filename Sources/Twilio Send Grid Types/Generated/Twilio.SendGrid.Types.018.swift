public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutValidationsEmailJobs200Response: Hashable, Sendable, JSON.Coded {
        public var jobId: String?
        public var uploadUri: String?
        public var uploadHeaders: [Twilio.SendGrid.PutValidationsEmailJobs200Response.UploadHeaders]?

        public init(jobId: String? = nil, uploadUri: String? = nil, uploadHeaders: [Twilio.SendGrid.PutValidationsEmailJobs200Response.UploadHeaders]? = nil) {
            self.jobId = jobId
            self.uploadUri = uploadUri
            self.uploadHeaders = uploadHeaders
        }
    }
}

extension Twilio.SendGrid.PutValidationsEmailJobs200Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadHeaders: Hashable, Sendable, JSON.Coded {
        public var header: String?
        public var value: String?

        public init(header: String? = nil, value: String? = nil) {
            self.header = header
            self.value = value
        }
    }
}
