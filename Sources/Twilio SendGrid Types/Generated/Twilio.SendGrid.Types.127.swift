public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpamReportEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.SpamReportEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var category: [String]?
        public var customArgs: [String: String]?

        public init(email: String, sgMessageId: String, sgEventId: String, timestamp: Int64, category: [String]? = nil, customArgs: [String: String]? = nil) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.category = category
            self.customArgs = customArgs
            self.event = .spamreport
        }

        private init(event: Twilio.SendGrid.SpamReportEvent.Event, email: String, sgMessageId: String, sgEventId: String, timestamp: Int64, category: [String]?, customArgs: [String: String]?) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.category = category
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.SpamReportEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.SpamReportEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spamreport
    }
}
