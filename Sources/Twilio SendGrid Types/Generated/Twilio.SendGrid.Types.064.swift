import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientExport: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Twilio.SendGrid.RecipientExport.Status
        public var createdAt: String
        public var updatedAt: String
        public var expiresAt: String
        public var completedAt: String?
        public var urls: [String]?
        public var message: String?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.Metadata?
        public var recipientCount: Int64?

        public init(
            id: String,
            status: Twilio.SendGrid.RecipientExport.Status,
            createdAt: String,
            updatedAt: String,
            expiresAt: String,
            completedAt: String? = nil,
            urls: [String]? = nil,
            message: String? = nil,
            metadata: Twilio.SendGrid.Metadata? = nil,
            recipientCount: Int64? = nil
        ) {
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.completedAt = completedAt
            self.urls = urls
            self.message = message
            self.metadata = metadata
            self.recipientCount = recipientCount
        }
    }
}

extension Twilio.SendGrid.RecipientExport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            case "failure": .failure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .failure: "failure"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.RecipientExport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case failure
        case other(String)
    }
}
