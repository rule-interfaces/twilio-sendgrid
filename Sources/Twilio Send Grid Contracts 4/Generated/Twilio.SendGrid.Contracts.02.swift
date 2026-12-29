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

extension TwilioSendGridContracts4.V3.TrackingSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GoogleAnalytics: GoogleAnalytics.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GoogleAnalyticsSettings
            func update(
                _ headers: TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GoogleAnalyticsSettings
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/tracking_settings/google_analytics"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/tracking_settings/google_analytics"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.Update.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics {
    public enum Request {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var utmCampaign: String?
        public var utmContent: String?
        public var utmMedium: String?
        public var utmSource: String?
        public var utmTerm: String?

        public init(enabled: Bool? = nil, utmCampaign: String? = nil, utmContent: String? = nil, utmMedium: String? = nil, utmSource: String? = nil, utmTerm: String? = nil) {
            self.enabled = enabled
            self.utmCampaign = utmCampaign
            self.utmContent = utmContent
            self.utmMedium = utmMedium
            self.utmSource = utmSource
            self.utmTerm = utmTerm
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
