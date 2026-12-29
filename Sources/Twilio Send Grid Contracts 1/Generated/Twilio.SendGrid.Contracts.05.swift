public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Partners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offerings: Offerings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningCatalog
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Offerings: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Partners.Offerings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partners/offerings"
    }
}
