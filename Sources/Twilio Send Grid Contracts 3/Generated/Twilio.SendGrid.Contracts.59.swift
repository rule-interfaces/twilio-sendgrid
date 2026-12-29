public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension TwilioSendGridContracts3.V3.Suppression {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unsubscribes: Unsubscribes.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Reply.List]
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/unsubscribes"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startTime: Int64?
        public var endTime: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var email: String?

        public init(startTime: Int64? = nil, endTime: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, email: String? = nil) {
            self.startTime = startTime
            self.endTime = endTime
            self.limit = limit
            self.offset = offset
            self.email = email
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(created: Int64, email: Coder::Coder.Text<Email::Email.Address>) {
            self.created = created
            self.email = email
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.Unsubscribes.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
