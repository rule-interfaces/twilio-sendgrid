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
    public struct Warmup: Warmup.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.List]
            func create(_ request: TwilioSendGridContracts2.V3.Ips.Warmup.Request.Create) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.Create]
            func get(ipAddress: String) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.Get]
            func delete(ipAddress: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.Warmup.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/warmup"
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips/warmup"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Ips.Warmup.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/warmup"
        \.ipAddress
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ips/warmup"
        \.ipAddress
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String?

        public init(ip: String? = nil) {
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var startDate: Int64

        public init(ip: String, startDate: Int64) {
            self.ip = ip
            self.startDate = startDate
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var startDate: Int64

        public init(ip: String, startDate: Int64) {
            self.ip = ip
            self.startDate = startDate
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Warmup.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var startDate: Int64

        public init(ip: String, startDate: Int64) {
            self.ip = ip
            self.startDate = startDate
        }
    }
}
