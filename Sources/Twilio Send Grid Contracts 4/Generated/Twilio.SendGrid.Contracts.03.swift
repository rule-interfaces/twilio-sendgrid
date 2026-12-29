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
    public struct Open: Open.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply.Get
            func update(
                _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply.Update
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/tracking_settings/open"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/tracking_settings/open"
        HTTP.Header.record(TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.Update.self)
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open {
    public enum Request {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open {
    public enum Reply {}
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
