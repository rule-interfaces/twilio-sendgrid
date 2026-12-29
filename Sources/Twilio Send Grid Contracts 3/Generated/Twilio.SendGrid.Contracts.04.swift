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

extension TwilioSendGridContracts3.V3.MailSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BouncePurge: BouncePurge.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsBouncePurge
            func update(
                _ headers: TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsBouncePurge
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/mail_settings/bounce_purge"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/mail_settings/bounce_purge"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var softBounces: Int64?
        public var hardBounces: Int64?

        public init(enabled: Bool? = nil, softBounces: Int64? = nil, hardBounces: Int64? = nil) {
            self.enabled = enabled
            self.softBounces = softBounces
            self.hardBounces = hardBounces
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
