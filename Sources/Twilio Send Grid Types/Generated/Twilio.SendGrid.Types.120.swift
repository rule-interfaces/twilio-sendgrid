public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClickEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.ClickEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var url: String?
        public var ip: String?
        public var useragent: String?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var urlOffset: Twilio.SendGrid.EngagementUrlOffset?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            url: String? = nil,
            ip: String? = nil,
            useragent: String? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            urlOffset: Twilio.SendGrid.EngagementUrlOffset? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.url = url
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.urlOffset = urlOffset
            self.customArgs = customArgs
            self.event = .click
        }

        private init(
            event: Twilio.SendGrid.ClickEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            url: String?,
            ip: String?,
            useragent: String?,
            category: [String]?,
            asmGroupId: Int64?,
            urlOffset: Twilio.SendGrid.EngagementUrlOffset?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.url = url
            self.ip = ip
            self.useragent = useragent
            self.category = category
            self.asmGroupId = asmGroupId
            self.urlOffset = urlOffset
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.ClickEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.ClickEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case click
    }
}
