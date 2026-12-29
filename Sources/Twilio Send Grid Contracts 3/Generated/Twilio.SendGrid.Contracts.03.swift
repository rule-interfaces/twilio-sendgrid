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
    public struct AddressWhitelist: AddressWhitelist.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsAddressWhitelabel200
            func update(
                _ headers: TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsAddressWhitelabel200
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/mail_settings/address_whitelist"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/mail_settings/address_whitelist"
        HTTP.Header.record(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var list: [String]?

        public init(enabled: Bool? = nil, list: [String]? = nil) {
            self.enabled = enabled
            self.list = list
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
