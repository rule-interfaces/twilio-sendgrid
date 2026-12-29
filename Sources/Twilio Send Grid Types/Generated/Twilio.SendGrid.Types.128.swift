public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUnsubscribeEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.GroupUnsubscribeEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var ip: String?
        public var useragent: String?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            ip: String? = nil,
            useragent: String? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.customArgs = customArgs
            self.event = .groupUnsubscribe
        }

        private init(
            event: Twilio.SendGrid.GroupUnsubscribeEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            ip: String?,
            useragent: String?,
            category: [String]?,
            asmGroupId: Int64?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.GroupUnsubscribeEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.GroupUnsubscribeEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUnsubscribe = "group_unsubscribe"
    }
}
