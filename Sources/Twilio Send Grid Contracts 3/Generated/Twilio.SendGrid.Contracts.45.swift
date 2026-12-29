public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var monthly: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly { get }
            var sums: TwilioSendGridContracts3.V3.Subusers.Stats.Sums { get }
            func list(_ query: TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.CategoryStats]
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Stats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers/stats"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subusers: String
        public var startDate: String
        public var limit: Int64?
        public var offset: Int64?
        public var aggregatedBy: TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery.AggregatedBy?
        public var endDate: String?

        public init(
            subusers: String,
            startDate: String,
            limit: Int64? = nil,
            offset: Int64? = nil,
            aggregatedBy: TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery.AggregatedBy? = nil,
            endDate: String? = nil
        ) {
            self.subusers = subusers
            self.startDate = startDate
            self.limit = limit
            self.offset = offset
            self.aggregatedBy = aggregatedBy
            self.endDate = endDate
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
    }
}
