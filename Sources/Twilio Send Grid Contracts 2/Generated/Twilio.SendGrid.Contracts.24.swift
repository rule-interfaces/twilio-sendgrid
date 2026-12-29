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

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> String
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/stats/automations/export"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Request.GetQuery.self).minimum(1, "ids") { $0.ids?.elements.count }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ids: Twilio.SendGrid.Joined<String>?
        public var timezone: String?

        public init(ids: Twilio.SendGrid.Joined<String>? = nil, timezone: String? = nil) {
            self.ids = ids
            self.timezone = timezone
        }
    }
}
