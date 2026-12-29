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

extension TwilioSendGridContracts2.V3.Contactdb.Segments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            func list(
                segmentId: Int64,
                _ query: TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/segments"
        \.segmentId
        "recipients"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?

        public init(page: Int64? = nil, pageSize: Int64? = nil) {
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var recipients: [Twilio.SendGrid.ContactdbRecipient200]

        public init(recipients: [Twilio.SendGrid.ContactdbRecipient200]) {
            self.recipients = recipients
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Segments.Recipients.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
