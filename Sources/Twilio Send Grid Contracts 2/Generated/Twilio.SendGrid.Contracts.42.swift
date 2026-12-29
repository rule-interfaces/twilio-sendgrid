public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assigned: Assigned.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Assigned.Reply.List]
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Assigned: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.Assigned.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/assigned"
    }
}

extension TwilioSendGridContracts2.V3.Ips.Assigned {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Assigned.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var pools: [String]
        public var warmup: Bool
        public var startDate: Int64

        public init(ip: String, pools: [String], warmup: Bool, startDate: Int64) {
            self.ip = ip
            self.pools = pools
            self.warmup = warmup
            self.startDate = startDate
        }
    }
}
