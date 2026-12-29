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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PartnerSettings: PartnerSettings.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts3.V3.PartnerSettings.Request.GetQuery,
                _ headers: TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get
        }
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.PartnerSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partner_settings"
        HTTP.Query.form(TwilioSendGridContracts3.V3.PartnerSettings.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get.Result]?

        public init(result: [TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var enabled: Bool
        public var name: String
        public var description: String

        public init(title: String, enabled: Bool, name: String, description: String) {
            self.title = title
            self.enabled = enabled
            self.name = name
            self.description = description
        }
    }
}
