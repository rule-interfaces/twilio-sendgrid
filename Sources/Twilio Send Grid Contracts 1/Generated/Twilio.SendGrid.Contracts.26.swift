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

extension TwilioSendGridContracts1.V3.User.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnforcedTls: EnforcedTls.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EnforcedTlsRequestResponse
            func update(
                _ headers: TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EnforcedTlsRequestResponse
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/settings/enforced_tls"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/settings/enforced_tls"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var requireTls: Bool?
        public var requireValidCert: Bool?
        public var version: Double?

        public init(requireTls: Bool? = nil, requireValidCert: Bool? = nil, version: Double? = nil) {
            self.requireTls = requireTls
            self.requireValidCert = requireValidCert
            self.version = version
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
