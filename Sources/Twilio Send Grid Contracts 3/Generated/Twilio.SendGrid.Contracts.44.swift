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
    public struct Sums: Sums.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.CategoryStats
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers/stats/sums"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var startDate: String
        public var sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery.SortByDirection?
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?
        public var aggregatedBy: String?
        public var sortByMetric: String?

        public init(
            startDate: String,
            sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery.SortByDirection? = nil,
            endDate: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            aggregatedBy: String? = nil,
            sortByMetric: String? = nil
        ) {
            self.startDate = startDate
            self.sortByDirection = sortByDirection
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
            self.aggregatedBy = aggregatedBy
            self.sortByMetric = sortByMetric
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery.SortByDirection {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery {
    public enum SortByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}
