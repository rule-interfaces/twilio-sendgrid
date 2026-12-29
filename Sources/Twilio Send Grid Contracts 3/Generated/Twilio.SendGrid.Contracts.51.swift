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

extension TwilioSendGridContracts3.V3.Asm.Suppressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Global: Global.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply.Create
            func get(
                email: String,
                _ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply.Get
            func delete(email: String, _ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/asm/suppressions/global"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/suppressions/global"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/asm/suppressions/global"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipientEmails: [Coder::Coder.Text<Email::Email.Address>]

        public init(recipientEmails: [Coder::Coder.Text<Email::Email.Address>]) {
            self.recipientEmails = recipientEmails
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipientEmails: [Coder::Coder.Text<Email::Email.Address>]

        public init(recipientEmails: [Coder::Coder.Text<Email::Email.Address>]) {
            self.recipientEmails = recipientEmails
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var recipientEmail: Coder::Coder.Text<Email::Email.Address>

        public init(recipientEmail: Coder::Coder.Text<Email::Email.Address>) {
            self.recipientEmail = recipientEmail
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Global.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
