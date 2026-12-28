public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnsubscribeEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.UnsubscribeEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var date: String
        public var ip: String?
        public var useragent: String?
        public var resellerId: String?
        public var category: [String]?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            date: String,
            ip: String? = nil,
            useragent: String? = nil,
            resellerId: String? = nil,
            category: [String]? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.date = date
            self.ip = ip
            self.useragent = useragent
            self.resellerId = resellerId
            self.category = category
            self.customArgs = customArgs
            self.event = .unsubscribe
        }

        private init(
            event: Twilio.SendGrid.UnsubscribeEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            date: String,
            ip: String?,
            useragent: String?,
            resellerId: String?,
            category: [String]?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.date = date
            self.ip = ip
            self.useragent = useragent
            self.resellerId = resellerId
            self.category = category
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.UnsubscribeEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.UnsubscribeEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unsubscribe
    }
}
