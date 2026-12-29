public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts4.V3.VerifiedSenders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func get(token: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Verify: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Verify.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/verified_senders/verify"
        \.token
    }
}
