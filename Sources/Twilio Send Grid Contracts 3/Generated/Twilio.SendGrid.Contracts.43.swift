public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monthly: Monthly.Interface, Sendable {
        public protocol Interface {
            func get(subuserName: String, _ query: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserStats
            func get(_ query: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserStats
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetSubuserName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers"
        \.subuserName
        "stats/monthly"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers/stats/monthly"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSubuserNameQuery: Hashable, Sendable, Form.Coded {
        public var date: String
        public var sortByMetric: String?
        public var sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery.SortByDirection?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            date: String,
            sortByMetric: String? = nil,
            sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery.SortByDirection? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.date = date
            self.sortByMetric = sortByMetric
            self.sortByDirection = sortByDirection
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: String
        public var subuser: String?
        public var sortByMetric: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByMetric?
        public var sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByDirection?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            date: String,
            subuser: String? = nil,
            sortByMetric: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByMetric? = nil,
            sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByDirection? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.date = date
            self.subuser = subuser
            self.sortByMetric = sortByMetric
            self.sortByDirection = sortByDirection
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery.SortByDirection {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery {
    public enum SortByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByMetric {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByDirection {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery {
    public enum SortByMetric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case blocks
        case bounces
        case clicks
        case delivered
        case opens
        case requests
        case uniqueClicks = "unique_clicks"
        case uniqueOpens = "unique_opens"
        case unsubscribes
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery {
    public enum SortByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
