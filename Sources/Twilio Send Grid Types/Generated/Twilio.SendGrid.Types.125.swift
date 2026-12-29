import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessedEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.ProcessedEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        @Named("smtp-id")
        public var smtpId: String
        public var sendAt: Int64?
        public var pool: Twilio.SendGrid.OutboundIpPoolMetadata?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            sendAt: Int64? = nil,
            pool: Twilio.SendGrid.OutboundIpPoolMetadata? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.sendAt = sendAt
            self.pool = pool
            self.category = category
            self.asmGroupId = asmGroupId
            self.customArgs = customArgs
            self.event = .processed
        }

        private init(
            event: Twilio.SendGrid.ProcessedEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            sendAt: Int64?,
            pool: Twilio.SendGrid.OutboundIpPoolMetadata?,
            category: [String]?,
            asmGroupId: Int64?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.sendAt = sendAt
            self.pool = pool
            self.category = category
            self.asmGroupId = asmGroupId
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.ProcessedEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.ProcessedEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case processed
    }
}
