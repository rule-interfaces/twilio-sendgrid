public import Coder
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_791
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            var download: TwilioSendGridContracts1.V3.Messages.Download { get }
            func list(_ query: TwilioSendGridContracts1.V3.Messages.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Reply.List
            func get(msgId: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Reply.Get
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/messages"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Messages.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/messages"
        \.msgId
    }
}

extension TwilioSendGridContracts1.V3.Messages {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        public var limit: Double?

        public init(query: String, limit: Double? = nil) {
            self.query = query
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var messages: [TwilioSendGridContracts1.V3.Messages.Reply.List.Messages]?

        public init(messages: [TwilioSendGridContracts1.V3.Messages.Reply.List.Messages]? = nil) {
            self.messages = messages
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var templateId: String
        public var asmGroupId: Int64
        public var teammate: String
        public var apiKeyId: String
        public var events: [TwilioSendGridContracts1.V3.Messages.Reply.Get.Events]
        public var originatingIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>
        public var categories: [String]
        public var uniqueArgs: String
        public var outboundIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>
        public var outboundIpType: TwilioSendGridContracts1.V3.Messages.Reply.Get.OutboundIpType
        public var fromEmail: Coder::Coder.Text<Email::Email.Address>?
        public var msgId: String?
        public var subject: String?
        public var toEmail: Coder::Coder.Text<Email::Email.Address>?
        public var status: TwilioSendGridContracts1.V3.Messages.Reply.Get.Status?

        public init(
            templateId: String,
            asmGroupId: Int64,
            teammate: String,
            apiKeyId: String,
            events: [TwilioSendGridContracts1.V3.Messages.Reply.Get.Events],
            originatingIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>,
            categories: [String],
            uniqueArgs: String,
            outboundIp: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>,
            outboundIpType: TwilioSendGridContracts1.V3.Messages.Reply.Get.OutboundIpType,
            fromEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            msgId: String? = nil,
            subject: String? = nil,
            toEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            status: TwilioSendGridContracts1.V3.Messages.Reply.Get.Status? = nil
        ) {
            self.templateId = templateId
            self.asmGroupId = asmGroupId
            self.teammate = teammate
            self.apiKeyId = apiKeyId
            self.events = events
            self.originatingIp = originatingIp
            self.categories = categories
            self.uniqueArgs = uniqueArgs
            self.outboundIp = outboundIp
            self.outboundIpType = outboundIpType
            self.fromEmail = fromEmail
            self.msgId = msgId
            self.subject = subject
            self.toEmail = toEmail
            self.status = status
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.List.Messages.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processed": .processed
            case "delivered": .delivered
            case "not_delivered": .notDelivered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processed: "processed"
        case .delivered: "delivered"
        case .notDelivered: "not_delivered"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.List.Messages {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processed
        case delivered
        case notDelivered
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var fromEmail: String
        public var msgId: String
        public var subject: String
        public var toEmail: String
        public var status: TwilioSendGridContracts1.V3.Messages.Reply.List.Messages.Status
        public var opensCount: Int64
        public var clicksCount: Int64
        public var lastEventTime: String

        public init(
            fromEmail: String,
            msgId: String,
            subject: String,
            toEmail: String,
            status: TwilioSendGridContracts1.V3.Messages.Reply.List.Messages.Status,
            opensCount: Int64,
            clicksCount: Int64,
            lastEventTime: String
        ) {
            self.fromEmail = fromEmail
            self.msgId = msgId
            self.subject = subject
            self.toEmail = toEmail
            self.status = status
            self.opensCount = opensCount
            self.clicksCount = clicksCount
            self.lastEventTime = lastEventTime
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processed": .processed
            case "delivered": .delivered
            case "not_delivered": .notDelivered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processed: "processed"
        case .delivered: "delivered"
        case .notDelivered: "not_delivered"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.EventName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bounced": .bounced
            case "opened": .opened
            case "clicked": .clicked
            case "processed": .processed
            case "dropped": .dropped
            case "delivered": .delivered
            case "deferred": .deferred
            case "spam_report": .spamReport
            case "unsubscribe": .unsubscribe
            case "group_unsubscribe": .groupUnsubscribe
            case "group_resubscribe": .groupResubscribe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounced: "bounced"
        case .opened: "opened"
        case .clicked: "clicked"
        case .processed: "processed"
        case .dropped: "dropped"
        case .delivered: "delivered"
        case .deferred: "deferred"
        case .spamReport: "spam_report"
        case .unsubscribe: "unsubscribe"
        case .groupUnsubscribe: "group_unsubscribe"
        case .groupResubscribe: "group_resubscribe"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.BounceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "soft": .soft
            case "hard": .hard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .soft: "soft"
        case .hard: "hard"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.Events {
    public enum EventName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounced
        case opened
        case clicked
        case processed
        case dropped
        case delivered
        case deferred
        case spamReport
        case unsubscribe
        case groupUnsubscribe
        case groupResubscribe
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.Events {
    public enum BounceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case soft
        case hard
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get.OutboundIpType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dedicated": .dedicated
            case "shared": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dedicated: "dedicated"
        case .shared: "shared"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processed
        case delivered
        case notDelivered
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Events: Hashable, Sendable, JSON.Coded {
        public var eventName: TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.EventName
        public var processed: String
        public var bounceType: TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.BounceType
        public var httpUserAgent: String
        public var mxServer: String
        public var reason: String?
        public var attemptNum: Int64?
        public var url: String?

        public init(
            eventName: TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.EventName,
            processed: String,
            bounceType: TwilioSendGridContracts1.V3.Messages.Reply.Get.Events.BounceType,
            httpUserAgent: String,
            mxServer: String,
            reason: String? = nil,
            attemptNum: Int64? = nil,
            url: String? = nil
        ) {
            self.eventName = eventName
            self.processed = processed
            self.bounceType = bounceType
            self.httpUserAgent = httpUserAgent
            self.mxServer = mxServer
            self.reason = reason
            self.attemptNum = attemptNum
            self.url = url
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Reply.Get {
    public enum OutboundIpType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dedicated
        case shared
        case other(String)
    }
}
