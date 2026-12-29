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
    public struct SpamReports: SpamReports.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply.ListQuery]
            func delete(
                _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2,
                _ request: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure)
            func list(
                email: Coder::Coder.Text<Email::Email.Address>,
                _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListEmailHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply.ListEmail]
            func delete(email: Coder::Coder.Text<Email::Email.Address>, _ headers: TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteEmailHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/spam_reports"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteHeaders: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/suppression/spam_reports"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.ListEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/suppression/spam_reports"
        HTTP.Segment.form(Coder::Coder.Text<Email::Email.Address>.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListEmailHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.DeleteEmail: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/suppression/spam_reports"
        HTTP.Segment.form(Coder::Coder.Text<Email::Email.Address>.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteEmailHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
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

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
    public struct ListQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
    public struct DeleteHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteHeaders: Hashable, Sendable, JSON.Coded {
        public var deleteAll: Bool?
        public var emails: [String]?

        public init(deleteAll: Bool? = nil, emails: [String]? = nil) {
            self.deleteAll = deleteAll
            self.emails = emails
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
    public struct ListEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request {
    public struct DeleteEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListQuery: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var ip: String

        public init(created: Int64, email: Coder::Coder.Text<Email::Email.Address>, ip: String) {
            self.created = created
            self.email = email
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmail: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var ip: String

        public init(created: Int64, email: Coder::Coder.Text<Email::Email.Address>, ip: String) {
            self.created = created
            self.email = email
            self.ip = ip
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListQueryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2 {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListEmailHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteEmailHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
