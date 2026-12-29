public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Sso.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SsoCertificateBody]
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Certificates: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Certificates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/sso/integrations"
        \.id
        "certificates"
    }
}
