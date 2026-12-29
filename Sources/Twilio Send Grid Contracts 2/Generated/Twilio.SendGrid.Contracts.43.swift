public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Ips.Pools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func create(
                poolName: String,
                _ request: TwilioSendGridContracts2.V3.Ips.Pools.Ips.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Pools.Ips.Reply.Create
            func delete(poolName: String, ip: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips/pools"
        \.poolName
        "ips"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Ips.Pools.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ips/pools"
        \.poolName
        "ips"
        \.ip
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String?

        public init(ip: String? = nil) {
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var pools: [String]
        public var startDate: Int64
        public var warmup: Bool

        public init(ip: String, pools: [String], startDate: Int64, warmup: Bool) {
            self.ip = ip
            self.pools = pools
            self.startDate = startDate
            self.warmup = warmup
        }
    }
}
