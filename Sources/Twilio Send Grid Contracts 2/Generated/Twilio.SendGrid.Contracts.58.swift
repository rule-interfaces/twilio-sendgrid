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

extension TwilioSendGridContracts2.V3.Contactdb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            var lists: TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists { get }
            var billableCount: TwilioSendGridContracts2.V3.Contactdb.Recipients.BillableCount { get }
            var count: TwilioSendGridContracts2.V3.Contactdb.Recipients.Count { get }
            var search: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search { get }
            func list(
                _ query: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateHeaders,
                _ request: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateBody]
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientResponse201
            func update(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateHeaders,
                _ request: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateBody]
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientResponse201
            func delete(_ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteHeaders, _ request: [String]) async throws(Twilio.SendGrid.Failure) -> JSON
            func get(recipientId: String, _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipient200
            func delete(recipientId: String, _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteRecipientIdHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/recipients"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/recipients"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateHeaders.self)
        HTTP.Body.json([TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateBody].self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/contactdb/recipients"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateHeaders.self)
        HTTP.Body.json([TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateBody].self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/recipients"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteHeaders.self)
        HTTP.Body.json([String].self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/contactdb/recipients/billable_count", "v3/contactdb/recipients/count", "v3/contactdb/recipients/search")
        "v3/contactdb/recipients"
        \.recipientId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.DeleteRecipientId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/recipients"
        \.recipientId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteRecipientIdHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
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

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var firstName: String?
        public var lastName: String?
        public var age: Int64?

        public init(email: Coder::Coder.Text<Email::Email.Address>, firstName: String? = nil, lastName: String? = nil, age: Int64? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.age = age
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var lastName: String?
        public var firstName: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, lastName: String? = nil, firstName: String? = nil) {
            self.email = email
            self.lastName = lastName
            self.firstName = firstName
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request {
    public struct DeleteRecipientIdHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var recipients: [JSON]

        public init(recipients: [JSON]) {
            self.recipients = recipients
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteRecipientIdHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteRecipientIdHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
