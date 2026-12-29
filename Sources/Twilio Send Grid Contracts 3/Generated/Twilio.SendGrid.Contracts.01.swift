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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Senders: Senders.Interface, Sendable {
        public protocol Interface {
            func list(_ headers: TwilioSendGridContracts3.V3.Senders.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Senders.Reply.List
            func create(
                _ headers: TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Senders.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId
            func get(senderId: Int64, _ headers: TwilioSendGridContracts3.V3.Senders.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId
            func update(
                senderId: Int64,
                _ headers: TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.Senders.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId
            func delete(senderId: Int64, _ headers: TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
            func resendVerification(senderId: Int64, _ headers: TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Senders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/senders"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/senders"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Senders.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/senders"
        \.senderId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/senders"
        \.senderId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Senders.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/senders"
        \.senderId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders.ResendVerification: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/senders"
        \.senderId
        "resend_verification"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Senders {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var address: String
        public var city: String
        public var country: String
        public var from: JSON?
        public var replyTo: JSON?
        @Named("address_2")
        public var address2: String?
        public var state: String?
        public var zip: String?

        public init(nickname: String, address: String, city: String, country: String, from: JSON? = nil, replyTo: JSON? = nil, address2: String? = nil, state: String? = nil, zip: String? = nil) {
            self.nickname = nickname
            self.address = address
            self.city = city
            self.country = country
            self.from = from
            self.replyTo = replyTo
            self.address2 = address2
            self.state = state
            self.zip = zip
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nickname: String?
        public var from: TwilioSendGridContracts3.V3.Senders.Request.Update.From?
        public var replyTo: TwilioSendGridContracts3.V3.Senders.Request.Update.ReplyTo?
        public var address: String?
        @Named("address_2")
        public var address2: String?
        public var city: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            nickname: String? = nil,
            from: TwilioSendGridContracts3.V3.Senders.Request.Update.From? = nil,
            replyTo: TwilioSendGridContracts3.V3.Senders.Request.Update.ReplyTo? = nil,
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

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request {
    public struct ResendVerificationHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Senders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.SenderId]?

        public init(result: [Twilio.SendGrid.SenderId]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.Update {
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

extension TwilioSendGridContracts3.V3.Senders.Request.Update {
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

extension TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
