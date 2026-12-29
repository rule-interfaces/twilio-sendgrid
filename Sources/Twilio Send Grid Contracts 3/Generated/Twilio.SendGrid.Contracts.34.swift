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

extension TwilioSendGridContracts3.V3.Geo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Geo.Stats.Reply.List]
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Geo.Stats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/geo/stats"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Geo.Stats.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var country: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.Country?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.AggregatedBy?
        public var endDate: String?

        public init(
            startDate: String,
            country: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.Country? = nil,
            aggregatedBy: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.AggregatedBy? = nil,
            endDate: String? = nil
        ) {
            self.startDate = startDate
            self.country = country
            self.aggregatedBy = aggregatedBy
            self.endDate = endDate
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var stats: [TwilioSendGridContracts3.V3.Geo.Stats.Reply.List.Stats]?

        public init(date: String? = nil, stats: [TwilioSendGridContracts3.V3.Geo.Stats.Reply.List.Stats]? = nil) {
            self.date = date
            self.stats = stats
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.Country {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery {
    public enum Country: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case us = "US"
        case ca = "CA"
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Geo.Stats.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var metrics: Twilio.SendGrid.AdvancedStatsClicksOpens?

        public init(type: String? = nil, name: String? = nil, metrics: Twilio.SendGrid.AdvancedStatsClicksOpens? = nil) {
            self.type = type
            self.name = name
            self.metrics = metrics
        }
    }
}
