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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.CreateHeaders,
                _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf
            func delete(
                id: String,
                ip: String,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/domains"
        \.id
        "ips"
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/whitelabel/domains"
        \.id
        "ips"
        \.ip
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String

        public init(ip: String) {
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
