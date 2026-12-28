import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveredEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.DeliveredEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        @Named("smtp-id")
        public var smtpId: String
        public var ip: String
        public var response: String
        public var tls: Int64?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var certErr: String?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            ip: String,
            response: String,
            tls: Int64? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            certErr: String? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.ip = ip
            self.response = response
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.certErr = certErr
            self.customArgs = customArgs
            self.event = .delivered
        }

        private init(
            event: Twilio.SendGrid.DeliveredEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            ip: String,
            response: String,
            tls: Int64?,
            category: [String]?,
            asmGroupId: Int64?,
            certErr: String?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.ip = ip
            self.response = response
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.certErr = certErr
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.DeliveredEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.DeliveredEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delivered
    }
}
