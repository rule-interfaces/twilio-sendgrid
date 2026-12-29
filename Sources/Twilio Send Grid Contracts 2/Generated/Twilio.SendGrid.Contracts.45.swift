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
    public struct Remaining: Remaining.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Remaining.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Remaining: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.Remaining.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips/remaining"
    }
}

extension TwilioSendGridContracts2.V3.Ips.Remaining {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Remaining.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: [TwilioSendGridContracts2.V3.Ips.Remaining.Reply.Get.Results]

        public init(results: [TwilioSendGridContracts2.V3.Ips.Remaining.Reply.Get.Results]) {
            self.results = results
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Remaining.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var remaining: Int64
        public var period: String
        public var pricePerIp: Double

        public init(remaining: Int64, period: String, pricePerIp: Double) {
            self.remaining = remaining
            self.period = period
            self.pricePerIp = pricePerIp
        }
    }
}
