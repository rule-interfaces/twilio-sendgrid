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

extension TwilioSendGridContracts2.V3.Contactdb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReservedFields: ReservedFields.Interface, Sendable {
        public protocol Interface {
            func get(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/reserved_fields"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var reservedFields: [TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply.Get.ReservedFields]?

        public init(reservedFields: [TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply.Get.ReservedFields]? = nil) {
            self.reservedFields = reservedFields
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.ReservedFields.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedFields: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?

        public init(name: String? = nil, type: String? = nil) {
            self.name = name
            self.type = type
        }
    }
}
