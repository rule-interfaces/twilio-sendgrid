import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Suppression.Bounces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classifications: Classifications.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQuery,
                _ headers: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery
            func get(
                classification: String,
                _ query: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationQuery,
                _ headers: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/bounces/classifications"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.GetClassification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/bounces/classifications"
        \.classification
        HTTP.Query.form(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?

        public init(startDate: String? = nil, endDate: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetClassificationQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String?
        public var endDate: String?

        public init(startDate: String? = nil, endDate: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request {
    public struct GetClassificationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQuery: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result]?

        public init(result: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClassification: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification.Result]?

        public init(result: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats.Classification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Content": .content
            case "Frequency or Volume Too High": .frequencyOrVolumeTooHigh
            case "Invalid Address": .invalidAddress
            case "Mailbox Unavailable": .mailboxUnavailable
            case "Reputation": .reputation
            case "Technical Failure": .technicalFailure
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
        case .technicalFailure: "Technical Failure"
        case .unclassified: "Unclassified"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case frequencyOrVolumeTooHigh
        case invalidAddress
        case mailboxUnavailable
        case reputation
        case technicalFailure
        case unclassified
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var classification: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats.Classification?
        public var count: Int64?

        public init(classification: TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats.Classification? = nil, count: Int64? = nil) {
            self.classification = classification
            self.count = count
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats]?

        public init(date: String? = nil, stats: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetQuery.Result.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Request.GetClassificationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var count: Int64?

        public init(domain: String? = nil, count: Int64? = nil) {
            self.domain = domain
            self.count = count
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification.Result.Stats]?

        public init(date: String? = nil, stats: [TwilioSendGridContracts3.V3.Suppression.Bounces.Classifications.Reply.GetClassification.Result.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}
