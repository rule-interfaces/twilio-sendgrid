public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailLogsMessage: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String
        public var sgMessageId: String
        public var subject: String
        public var toEmail: String
        public var status: Twilio.SendGrid.EmailLogsMessage.Status
        public var sgMessageIdCreatedAt: String
        public var reason: String?

        public init(fromEmail: String, sgMessageId: String, subject: String, toEmail: String, status: Twilio.SendGrid.EmailLogsMessage.Status, sgMessageIdCreatedAt: String, reason: String? = nil) {
            self.fromEmail = fromEmail
            self.sgMessageId = sgMessageId
            self.subject = subject
            self.toEmail = toEmail
            self.status = status
            self.sgMessageIdCreatedAt = sgMessageIdCreatedAt
            self.reason = reason
        }
    }
}

extension Twilio.SendGrid.EmailLogsMessage.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processed": .processed
            case "delivered": .delivered
            case "deferred": .deferred
            case "dropped": .dropped
            case "bounced": .bounced
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processed: "processed"
        case .delivered: "delivered"
        case .deferred: "deferred"
        case .dropped: "dropped"
        case .bounced: "bounced"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.EmailLogsMessage {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processed
        case delivered
        case deferred
        case dropped
        case bounced
        case blocked
        case other(String)
    }
}
