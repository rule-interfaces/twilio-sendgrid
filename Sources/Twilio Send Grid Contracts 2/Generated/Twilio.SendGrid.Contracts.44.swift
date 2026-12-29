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
    public struct Pools: Pools.Interface, Sendable {
        public protocol Interface {
            var ips: TwilioSendGridContracts2.V3.Ips.Pools.Ips { get }
            func list() async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.IpPools200]
            func create(_ request: TwilioSendGridContracts2.V3.Ips.Pools.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpPools200
            func get(poolName: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Pools.Reply.Get
            func replace(poolName: String, _ request: TwilioSendGridContracts2.V3.Ips.Pools.Request.Replace) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpPools200
            func delete(poolName: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.Pools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/pools"
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips/pools"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Ips.Pools.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/pools"
        \.poolName
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/ips/pools"
        \.poolName
        HTTP.Body.json(TwilioSendGridContracts2.V3.Ips.Pools.Request.Replace.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ips/pools"
        \.poolName
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Pools {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var poolName: String?
        public var ips: [String]?

        public init(poolName: String? = nil, ips: [String]? = nil) {
            self.poolName = poolName
            self.ips = ips
        }
    }
}
