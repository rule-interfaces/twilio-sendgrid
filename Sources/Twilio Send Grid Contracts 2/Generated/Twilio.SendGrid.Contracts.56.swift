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

extension TwilioSendGridContracts2.V3.Contactdb.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientCount200
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/recipients/count"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Count.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
