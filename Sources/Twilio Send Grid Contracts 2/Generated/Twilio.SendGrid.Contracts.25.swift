public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Automations: Automations.Interface, Sendable {
        public protocol Interface {
            var links: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links { get }
            var export: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export { get }
            func list(_ query: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutomationsResponse
            func get(id: String, _ query: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutomationsResponse
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/stats/automations"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.ListQuery.self).minimum(1, "automation_ids") { $0.automationIds?.elements.count }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/marketing/stats/automations/export")
        "v3/marketing/stats/automations"
        \.id
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var automationIds: Twilio.SendGrid.Joined<String>?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(automationIds: Twilio.SendGrid.Joined<String>? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.automationIds = automationIds
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupBy: Twilio.SendGrid.Joined<String>?
        public var stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery.AggregatedBy?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var timezone: String?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(
            groupBy: Twilio.SendGrid.Joined<String>? = nil,
            stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
            aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery.AggregatedBy? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            timezone: String? = nil,
            pageSize: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.groupBy = groupBy
            self.stepIds = stepIds
            self.aggregatedBy = aggregatedBy
            self.startDate = startDate
            self.endDate = endDate
            self.timezone = timezone
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery.AggregatedBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery {
    public enum AggregatedBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case total
    }
}
