public import Coder
public import Form
import Form_IETF_RFC_4122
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

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsLinkStatsResponse
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/stats/singlesends"
        \.id
        "links"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.GroupBy>?
        public var abVariationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var abPhaseId: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.AbPhaseId?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.GroupBy>? = nil,
            abVariationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            abPhaseId: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.AbPhaseId? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.groupBy = groupBy
            self.abVariationId = abVariationId
            self.abPhaseId = abPhaseId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.GroupBy {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.AbPhaseId {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery {
    public enum GroupBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abVariation = "ab_variation"
        case abPhase = "ab_phase"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery {
    public enum AbPhaseId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case test
        case send
    }
}
