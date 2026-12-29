public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts4.V3.TrackingSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubscriptionTrackingSettings
            func update(
                _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubscriptionTrackingSettings
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/tracking_settings/subscription"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/tracking_settings/subscription"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.Update.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription {
    public enum Request {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var htmlContent: String?
        public var landing: String?
        public var plainContent: String?
        public var replace: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(enabled: Bool? = nil, htmlContent: String? = nil, landing: String? = nil, plainContent: String? = nil, replace: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.enabled = enabled
            self.htmlContent = htmlContent
            self.landing = landing
            self.plainContent = plainContent
            self.replace = replace
            self.url = url
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
