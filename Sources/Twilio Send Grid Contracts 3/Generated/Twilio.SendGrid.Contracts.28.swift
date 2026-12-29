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
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Categories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var sums: TwilioSendGridContracts3.V3.Categories.Stats.Sums { get }
            func list(
                _ query: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.CategoryStats]
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Categories.Stats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/categories/stats"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var categories: String
        public var endDate: String?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery.AggregatedBy?

        public init(startDate: String, categories: String, endDate: String? = nil, aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery.AggregatedBy? = nil) {
            self.startDate = startDate
            self.categories = categories
            self.endDate = endDate
            self.aggregatedBy = aggregatedBy
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
