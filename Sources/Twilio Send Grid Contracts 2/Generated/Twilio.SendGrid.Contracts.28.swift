public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Singlesends: Singlesends.Interface, Sendable {
        public protocol Interface {
            var links: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links { get }
            var export: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Export { get }
            func list(_ query: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsResponse
            func get(id: String, _ query: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsResponse
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/stats/singlesends"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.ListQuery.self).minimum(1, "singlesend_ids") { $0.singlesendIds?.elements.count }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/marketing/stats/singlesends/export")
        "v3/marketing/stats/singlesends"
        \.id
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var singlesendIds: Twilio.SendGrid.Joined<String>?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(singlesendIds: Twilio.SendGrid.Joined<String>? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.singlesendIds = singlesendIds
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.AggregatedBy?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var timezone: String?
        public var pageSize: Int64?
        public var pageToken: String?
        public var groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.GroupBy>?

        public init(
            aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.AggregatedBy? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            timezone: String? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.GroupBy>? = nil
        ) {
            self.aggregatedBy = aggregatedBy
            self.startDate = startDate
            self.endDate = endDate
            self.timezone = timezone
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.groupBy = groupBy
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.GroupBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case total
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abVariation = "ab_variation"
        case abPhase = "ab_phase"
    }
}
