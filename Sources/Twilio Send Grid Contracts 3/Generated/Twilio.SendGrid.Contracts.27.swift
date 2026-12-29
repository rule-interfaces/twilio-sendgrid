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
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Categories.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sums: Sums.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery,
                _ headers: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.CategoryStats
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/categories/stats/sums"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var sortByMetric: String?
        public var sortByDirection: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.SortByDirection?
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.AggregatedBy?

        public init(
            startDate: String,
            sortByMetric: String? = nil,
            sortByDirection: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.SortByDirection? = nil,
            endDate: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.AggregatedBy? = nil
        ) {
            self.startDate = startDate
            self.sortByMetric = sortByMetric
            self.sortByDirection = sortByDirection
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
            self.aggregatedBy = aggregatedBy
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.SortByDirection {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery {
    public enum SortByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
