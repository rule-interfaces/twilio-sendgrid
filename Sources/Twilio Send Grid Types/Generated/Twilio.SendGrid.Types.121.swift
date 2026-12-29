import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.DeferredEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        @Named("smtp-id")
        public var smtpId: String
        public var response: String
        public var attempt: String
        public var ip: String?
        public var tls: Int64?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var certErr: String?
        public var domain: String?
        public var from: String?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            response: String,
            attempt: String,
            ip: String? = nil,
            tls: Int64? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            certErr: String? = nil,
            domain: String? = nil,
            from: String? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.response = response
            self.attempt = attempt
            self.ip = ip
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.certErr = certErr
            self.domain = domain
            self.from = from
            self.customArgs = customArgs
            self.event = .deferred
        }

        private init(
            event: Twilio.SendGrid.DeferredEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            smtpId: String,
            response: String,
            attempt: String,
            ip: String?,
            tls: Int64?,
            category: [String]?,
            asmGroupId: Int64?,
            certErr: String?,
            domain: String?,
            from: String?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.smtpId = smtpId
            self.response = response
            self.attempt = attempt
            self.ip = ip
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.certErr = certErr
            self.domain = domain
            self.from = from
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.DeferredEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.DeferredEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deferred
    }
}
