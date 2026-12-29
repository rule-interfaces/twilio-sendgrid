public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts4.V3.VerifiedSenders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply.Get
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Domains: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/verified_senders/domains"
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Domains {
    public enum Reply {}
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var results: TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply.Get.Results

        public init(results: TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply.Get.Results) {
            self.results = results
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var softFailures: [String]
        public var hardFailures: [String]

        public init(softFailures: [String], hardFailures: [String]) {
            self.softFailures = softFailures
            self.hardFailures = hardFailures
        }
    }
}
