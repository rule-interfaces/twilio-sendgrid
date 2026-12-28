import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BounceEvent: Hashable, Sendable, JSON.Coded {
        public let event: Twilio.SendGrid.BounceEvent.Event
        public var email: String
        public var sgMessageId: String
        public var sgEventId: String
        public var timestamp: Int64
        public var type: Twilio.SendGrid.BounceEvent.TypeValue
        @Named("smtp-id")
        public var smtpId: String?
        public var ip: String?
        public var tls: Int64?
        public var category: [String]?
        public var asmGroupId: Int64?
        public var bounceClassification: Twilio.SendGrid.BounceEvent.BounceClassification?
        public var reason: String?
        public var status: String?
        public var certErr: String?
        public var customArgs: [String: String]?

        public init(
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            type: Twilio.SendGrid.BounceEvent.TypeValue,
            smtpId: String? = nil,
            ip: String? = nil,
            tls: Int64? = nil,
            category: [String]? = nil,
            asmGroupId: Int64? = nil,
            bounceClassification: Twilio.SendGrid.BounceEvent.BounceClassification? = nil,
            reason: String? = nil,
            status: String? = nil,
            certErr: String? = nil,
            customArgs: [String: String]? = nil
        ) {
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.type = type
            self.smtpId = smtpId
            self.ip = ip
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.bounceClassification = bounceClassification
            self.reason = reason
            self.status = status
            self.certErr = certErr
            self.customArgs = customArgs
            self.event = .bounce
        }

        private init(
            event: Twilio.SendGrid.BounceEvent.Event,
            email: String,
            sgMessageId: String,
            sgEventId: String,
            timestamp: Int64,
            type: Twilio.SendGrid.BounceEvent.TypeValue,
            smtpId: String?,
            ip: String?,
            tls: Int64?,
            category: [String]?,
            asmGroupId: Int64?,
            bounceClassification: Twilio.SendGrid.BounceEvent.BounceClassification?,
            reason: String?,
            status: String?,
            certErr: String?,
            customArgs: [String: String]?
        ) {
            self.event = event
            self.email = email
            self.sgMessageId = sgMessageId
            self.sgEventId = sgEventId
            self.timestamp = timestamp
            self.type = type
            self.smtpId = smtpId
            self.ip = ip
            self.tls = tls
            self.category = category
            self.asmGroupId = asmGroupId
            self.bounceClassification = bounceClassification
            self.reason = reason
            self.status = status
            self.certErr = certErr
            self.customArgs = customArgs
        }
    }
}

extension Twilio.SendGrid.BounceEvent.Event {
    public var description: String { rawValue }
}

extension Twilio.SendGrid.BounceEvent.BounceClassification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Content": .content
            case "Frequency or Volume Too High": .frequencyOrVolumeTooHigh
            case "Invalid Address": .invalidAddress
            case "Mailbox Unavailable": .mailboxUnavailable
            case "Reputation": .reputation
            case "Technical": .technical
            case "Unclassified": .unclassified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "Content"
        case .frequencyOrVolumeTooHigh: "Frequency or Volume Too High"
        case .invalidAddress: "Invalid Address"
        case .mailboxUnavailable: "Mailbox Unavailable"
        case .reputation: "Reputation"
        case .technical: "Technical"
        case .unclassified: "Unclassified"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.BounceEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bounce": .bounce
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounce: "bounce"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.BounceEvent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bounce
    }
}

extension Twilio.SendGrid.BounceEvent {
    public enum BounceClassification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case frequencyOrVolumeTooHigh
        case invalidAddress
        case mailboxUnavailable
        case reputation
        case technical
        case unclassified
        case other(String)
    }
}

extension Twilio.SendGrid.BounceEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case blocked
        case other(String)
    }
}
