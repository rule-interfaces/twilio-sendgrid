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

extension TwilioSendGridContracts3.V3.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery]
            func list(
                clientType: String,
                _ query: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery,
                _ headers: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType]
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Clients.Stats.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/clients/stats"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.ListClientType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/clients"
        \.clientType
        "stats"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var endDate: String?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery.AggregatedBy?

        public init(startDate: String, endDate: String? = nil, aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery.AggregatedBy? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.aggregatedBy = aggregatedBy
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request {
    public struct ListQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListClientTypeQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var endDate: String?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery.AggregatedBy?

        public init(startDate: String, endDate: String? = nil, aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery.AggregatedBy? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.aggregatedBy = aggregatedBy
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request {
    public struct ListClientTypeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQuery: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery.Stats]?

        public init(date: String? = nil, stats: [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientType: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType.Stats]?

        public init(date: String? = nil, stats: [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var metrics: Twilio.SendGrid.AdvancedStatsOpens?

        public init(type: String? = nil, name: String? = nil, metrics: Twilio.SendGrid.AdvancedStatsOpens? = nil) {
            self.type = type
            self.name = name
            self.metrics = metrics
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var metrics: Twilio.SendGrid.AdvancedStatsOpens?

        public init(type: String? = nil, name: String? = nil, metrics: Twilio.SendGrid.AdvancedStatsOpens? = nil) {
            self.type = type
            self.name = name
            self.metrics = metrics
        }
    }
}
