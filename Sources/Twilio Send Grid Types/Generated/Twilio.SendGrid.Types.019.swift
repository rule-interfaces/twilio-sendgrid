public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetValidationsEmailJobsJobId200Response: Hashable, Sendable, JSON.Coded {
        public var result: Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result?

        public init(result: Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result? = nil) {
            self.result = result
        }
    }
}

extension Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Initiated": .initiated
            case "Queued": .queued
            case "Ready": .ready
            case "Processing": .processing
            case "Done": .done
            case "Error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initiated: "Initiated"
        case .queued: "Queued"
        case .ready: "Ready"
        case .processing: "Processing"
        case .done: "Done"
        case .error: "Error"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initiated
        case queued
        case ready
        case processing
        case done
        case error
        case other(String)
    }
}

extension Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Twilio.SendGrid.GetValidationsEmailJobsJobId200Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result.Status?
        public var segments: Double?
        public var segmentsProcessed: Double?
        public var isDownloadAvailable: Bool?
        public var startedAt: Double?
        public var finishedAt: Double?
        public var errors: [Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result.Errors]?

        public init(
            id: String? = nil,
            status: Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result.Status? = nil,
            segments: Double? = nil,
            segmentsProcessed: Double? = nil,
            isDownloadAvailable: Bool? = nil,
            startedAt: Double? = nil,
            finishedAt: Double? = nil,
            errors: [Twilio.SendGrid.GetValidationsEmailJobsJobId200Response.Result.Errors]? = nil
        ) {
            self.id = id
            self.status = status
            self.segments = segments
            self.segmentsProcessed = segmentsProcessed
            self.isDownloadAvailable = isDownloadAvailable
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.errors = errors
        }
    }
}
