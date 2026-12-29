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

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Senders: Senders.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Senders.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender
            func get(id: Int64, _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender
            func update(
                id: Int64,
                _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender
            func delete(id: Int64, _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func resendVerification(id: Int64, _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Senders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/senders"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/senders"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/senders"
        \.id
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/senders"
        \.id
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/senders"
        \.id
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.ResendVerification: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/senders"
        \.id
        "resend_verification"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.From
        public var replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.ReplyTo
        public var address: String
        public var city: String
        public var country: String
        @Named("address_2")
        public var address2: String?
        public var state: String?
        public var zip: String?

        public init(
            nickname: String,
            from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.From,
            replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.ReplyTo,
            address: String,
            city: String,
            country: String,
            address2: String? = nil,
            state: String? = nil,
            zip: String? = nil
        ) {
            self.nickname = nickname
            self.from = from
            self.replyTo = replyTo
            self.address = address
            self.city = city
            self.country = country
            self.address2 = address2
            self.state = state
            self.zip = zip
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nickname: String?
        public var from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.From?
        public var replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.ReplyTo?
        public var address: String?
        @Named("address_2")
        public var address2: String?
        public var city: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            nickname: String? = nil,
            from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.From? = nil,
            replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.ReplyTo? = nil,
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.nickname = nickname
            self.from = from
            self.replyTo = replyTo
            self.address = address
            self.address2 = address2
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request {
    public struct ResendVerificationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.Sender]?

        public init(results: [Twilio.SendGrid.Sender]? = nil) {
            self.results = results
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String

        public init(email: String, name: String) {
            self.email = email
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyTo: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var name: String?

        public init(email: String, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct From: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplyTo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?

        public init(email: String? = nil, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
