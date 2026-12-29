import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DroppedEvent: Hashable, Sendable, JSON.Coded {
        public var event: Twilio.SendGrid.DroppedEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        @Named("smtp-id")
        public var smtpId: String
        public var reason: String
        public var pool: Twilio.SendGrid.OutboundIpPoolMetadata?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var message: String?
        public var customArgs: [String: String]?

        public init(
            event: Twilio.SendGrid.DroppedEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            reason: String,
            pool: Twilio.SendGrid.OutboundIpPoolMetadata? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            message: String? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.reason = reason
            self.pool = pool
            self.category = category
            self.asmGroupId = asmGroupId
            self.message = message
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.DroppedEvent.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dropped": .dropped
            case "cancel_drop": .cancelDrop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropped: "dropped"
        case .cancelDrop: "cancel_drop"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.DroppedEvent {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropped
        case cancelDrop
        case other(String)
    }
}
