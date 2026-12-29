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
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Whitelabel.Links {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetQuery,
                _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/links/default"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var domain: String?

        public init(domain: String? = nil) {
            self.domain = domain
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
