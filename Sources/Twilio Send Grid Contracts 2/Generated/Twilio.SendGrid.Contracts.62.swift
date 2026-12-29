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
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts2.V3.Contactdb.Status.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Status.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/status"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Status.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var status: [TwilioSendGridContracts2.V3.Contactdb.Status.Reply.Get.Status]?

        public init(status: [TwilioSendGridContracts2.V3.Contactdb.Status.Reply.Get.Status]? = nil) {
            self.status = status
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Status.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: String?

        public init(id: String? = nil, value: String? = nil) {
            self.id = id
            self.value = value
        }
    }
}
