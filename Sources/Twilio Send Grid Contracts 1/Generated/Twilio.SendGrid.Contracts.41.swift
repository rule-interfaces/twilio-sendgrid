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

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery,
                _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List]
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/webhooks/parse/stats"
        HTTP.Query.form(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var limit: String?
        public var offset: String?
        public var aggregatedBy: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery.AggregatedBy?
        public var endDate: String?

        public init(
            startDate: String,
            limit: String? = nil,
            offset: String? = nil,
            aggregatedBy: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery.AggregatedBy? = nil,
            endDate: String? = nil
        ) {
            self.startDate = startDate
            self.limit = limit
            self.offset = offset
            self.aggregatedBy = aggregatedBy
            self.endDate = endDate
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var stats: [TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List.Stats]

        public init(date: String, stats: [TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List.Stats]) {
            self.date = date
            self.stats = stats
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List.Stats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var received: Double

        public init(received: Double) {
            self.received = received
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        public var metrics: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List.Stats.Metrics?

        public init(metrics: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List.Stats.Metrics? = nil) {
            self.metrics = metrics
        }
    }
}
