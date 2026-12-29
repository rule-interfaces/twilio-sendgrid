public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_791
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func replace(
                subuserName: String,
                _ request: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Subusers.Ips.Reply.Replace
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Ips: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Ips.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/subusers"
        \.subuserName
        "ips"
        HTTP.Body.json([Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>].self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Subusers.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]?

        public init(ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]? = nil) {
            self.ips = ips
        }
    }
}
