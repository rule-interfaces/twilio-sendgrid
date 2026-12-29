public import Coder
public import Form
public import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutmoationsLinkStatsResponse
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/stats/automations"
        \.id
        "links"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var groupBy: Twilio.SendGrid.Joined<String>?
        public var stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var pageSize: Int64?
        public var pageToken: String?

        public init(groupBy: Twilio.SendGrid.Joined<String>? = nil, stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.groupBy = groupBy
            self.stepIds = stepIds
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
