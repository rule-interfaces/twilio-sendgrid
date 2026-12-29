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
    public struct InvalidEmails: InvalidEmails.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.InvalidEmail]
            func delete(
                _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2,
                _ request: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure)
            func list(email: String, _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListEmailHeaders) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.InvalidEmail]
            func delete(email: String, _ headers: TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteEmailHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/invalid_emails"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteHeaders: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/suppression/invalid_emails"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.ListEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/invalid_emails"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListEmailHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.DeleteEmail: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/suppression/invalid_emails"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteEmailHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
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

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
    public struct ListQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
    public struct DeleteHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHeaders: Hashable, Sendable, JSON.Coded {
        public var deleteAll: Bool?
        public var emails: [Coder::Coder.Text<Email::Email.Address>]?

        public init(deleteAll: Bool? = nil, emails: [Coder::Coder.Text<Email::Email.Address>]? = nil) {
            self.deleteAll = deleteAll
            self.emails = emails
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
    public struct ListEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request {
    public struct DeleteEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2 {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListEmailHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteEmailHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
