public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebsiteAccess: WebsiteAccess.Interface, Sendable {
        public protocol Interface {
            func update(subuserName: String, _ request: TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Request.Update) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.WebsiteAccess: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/subusers"
        \.subuserName
        "website_access"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.WebsiteAccess {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}
