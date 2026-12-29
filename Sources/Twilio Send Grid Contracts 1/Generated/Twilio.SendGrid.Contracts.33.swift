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

extension TwilioSendGridContracts1.V3.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            func get(_ headers: TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Profile.Reply.Get
            func update(
                _ headers: TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts1.V3.User.Profile.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.UserProfile
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.User.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/user/profile"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Profile.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/user/profile"
        HTTP.Header.record(TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts1.V3.User.Profile.Request.Update.self)
    }
}

extension TwilioSendGridContracts1.V3.User.Profile {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.User.Profile.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var city: String?
        public var company: String?
        public var country: String?
        public var firstName: String?
        public var lastName: String?
        public var phone: String?
        public var state: String?
        public var website: String?
        public var zip: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            company: String? = nil,
            country: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            state: String? = nil,
            website: String? = nil,
            zip: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.city = city
            self.company = company
            self.country = country
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.state = state
            self.website = website
            self.zip = zip
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.User.Profile.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var city: String
        public var company: String
        public var country: String
        public var firstName: String
        public var lastName: String
        public var phone: String
        public var state: String
        public var website: String
        public var zip: String
        public var address2: String?

        public init(
            address: String,
            city: String,
            company: String,
            country: String,
            firstName: String,
            lastName: String,
            phone: String,
            state: String,
            website: String,
            zip: String,
            address2: String? = nil
        ) {
            self.address = address
            self.city = city
            self.company = company
            self.country = country
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.state = state
            self.website = website
            self.zip = zip
            self.address2 = address2
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
