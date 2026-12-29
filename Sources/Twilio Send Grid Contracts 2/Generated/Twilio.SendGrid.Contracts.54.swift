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

extension TwilioSendGridContracts2.V3.Contactdb.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            func list(
                recipientId: String,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/recipients"
        \.recipientId
        "lists"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var lists: [Twilio.SendGrid.ContactdbList2xx]?

        public init(lists: [Twilio.SendGrid.ContactdbList2xx]? = nil) {
            self.lists = lists
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
