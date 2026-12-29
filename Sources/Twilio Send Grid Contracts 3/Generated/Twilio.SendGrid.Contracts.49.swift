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

extension TwilioSendGridContracts3.V3.Asm.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var search: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Search { get }
            func list(
                groupId: String,
                _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [Coder::Coder.Text<Email::Email.Address>]
            func create(
                groupId: String,
                _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Reply.Create
            func delete(groupId: String, email: String, _ headers: TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/groups"
        \.groupId
        "suppressions"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/asm/groups"
        \.groupId
        "suppressions"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/asm/groups"
        \.groupId
        "suppressions"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipientEmails: [Coder::Coder.Text<Email::Email.Address>]

        public init(recipientEmails: [Coder::Coder.Text<Email::Email.Address>]) {
            self.recipientEmails = recipientEmails
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipientEmails: [Coder::Coder.Text<Email::Email.Address>]?

        public init(recipientEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil) {
            self.recipientEmails = recipientEmails
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Groups.Suppressions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
