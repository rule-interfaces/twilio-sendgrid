import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts4.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrackingSettings: TrackingSettings.Interface, Sendable {
        public protocol Interface {
            var click: TwilioSendGridContracts4.V3.TrackingSettings.Click { get }
            var googleAnalytics: TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics { get }
            var open: TwilioSendGridContracts4.V3.TrackingSettings.Open { get }
            var subscription: TwilioSendGridContracts4.V3.TrackingSettings.Subscription { get }
            func get(_ headers: TwilioSendGridContracts4.V3.TrackingSettings.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Reply.Get
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.TrackingSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/tracking_settings"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings {
    public enum Request {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings {
    public enum Reply {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts4.V3.TrackingSettings.Reply.Get.Result]?

        public init(result: [TwilioSendGridContracts4.V3.TrackingSettings.Reply.Get.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var title: String?
        public var description: String?
        public var enabled: Bool?

        public init(name: String? = nil, title: String? = nil, description: String? = nil, enabled: Bool? = nil) {
            self.name = name
            self.title = title
            self.description = description
            self.enabled = enabled
        }
    }
}
