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
    public struct Footer: Footer.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts3.V3.MailSettings.Footer.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsFooter
            func update(
                _ headers: TwilioSendGridContracts3.V3.MailSettings.Footer.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.MailSettings.Footer.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsFooter
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/mail_settings/footer"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.Footer.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/mail_settings/footer"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.Footer.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.MailSettings.Footer.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var htmlContent: String?
        public var plainContent: String?

        public init(enabled: Bool? = nil, htmlContent: String? = nil, plainContent: String? = nil) {
            self.enabled = enabled
            self.htmlContent = htmlContent
            self.plainContent = plainContent
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.Footer.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
