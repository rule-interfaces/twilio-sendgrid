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
    public struct Teammates: Teammates.Interface, Sendable {
        public protocol Interface {
            var pending: TwilioSendGridContracts3.V3.Teammates.Pending { get }
            var subuserAccess: TwilioSendGridContracts3.V3.Teammates.SubuserAccess { get }
            func list(
                _ query: TwilioSendGridContracts3.V3.Teammates.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.List
            func create(
                _ headers: TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Teammates.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Create
            func get(username: String, _ headers: TwilioSendGridContracts3.V3.Teammates.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Get
            func update(
                username: String,
                _ headers: TwilioSendGridContracts3.V3.Teammates.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.Teammates.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Update
            func delete(username: String, _ headers: TwilioSendGridContracts3.V3.Teammates.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Teammates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/teammates"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Teammates.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/teammates"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Teammates.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/teammates/pending")
        "v3/teammates"
        \.username
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/teammates"
        \.username
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Teammates.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/teammates"
        \.username
        HTTP.Header.record(TwilioSendGridContracts3.V3.Teammates.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var scopes: [String]
        public var isAdmin: Bool

        public init(email: String, scopes: [String], isAdmin: Bool) {
            self.email = email
            self.scopes = scopes
            self.isAdmin = isAdmin
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]
        public var isAdmin: Bool

        public init(scopes: [String], isAdmin: Bool) {
            self.scopes = scopes
            self.isAdmin = isAdmin
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Teammates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts3.V3.Teammates.Reply.List.Result]?

        public init(result: [TwilioSendGridContracts3.V3.Teammates.Reply.List.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var email: String?
        public var scopes: [JSON]?
        public var isAdmin: Bool?

        public init(token: String? = nil, email: String? = nil, scopes: [JSON]? = nil, isAdmin: Bool? = nil) {
            self.token = token
            self.email = email
            self.scopes = scopes
            self.isAdmin = isAdmin
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var firstName: String?
        public var lastName: String?
        public var email: String?
        public var scopes: [JSON]?
        public var userType: TwilioSendGridContracts3.V3.Teammates.Reply.Get.UserType?
        public var isAdmin: Bool?
        public var phone: String?
        public var website: String?
        public var address: String?
        public var address2: String?
        public var city: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            scopes: [JSON]? = nil,
            userType: TwilioSendGridContracts3.V3.Teammates.Reply.Get.UserType? = nil,
            isAdmin: Bool? = nil,
            phone: String? = nil,
            website: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.scopes = scopes
            self.userType = userType
            self.isAdmin = isAdmin
            self.phone = phone
            self.website = website
            self.address = address
            self.address2 = address2
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var firstName: String?
        public var lastName: String?
        public var email: String?
        public var scopes: [String]?
        public var userType: TwilioSendGridContracts3.V3.Teammates.Reply.Update.UserType?
        public var isAdmin: Bool?
        public var phone: String?
        public var website: String?
        public var address: String?
        public var address2: String?
        public var city: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            email: String? = nil,
            scopes: [String]? = nil,
            userType: TwilioSendGridContracts3.V3.Teammates.Reply.Update.UserType? = nil,
            isAdmin: Bool? = nil,
            phone: String? = nil,
            website: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.scopes = scopes
            self.userType = userType
            self.isAdmin = isAdmin
            self.phone = phone
            self.website = website
            self.address = address
            self.address2 = address2
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.List.Result.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "owner": .owner
            case "teammate": .teammate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .owner: "owner"
        case .teammate: "teammate"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.List.Result {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case owner
        case teammate
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var userType: TwilioSendGridContracts3.V3.Teammates.Reply.List.Result.UserType?
        public var isAdmin: Bool?
        public var phone: String?
        public var website: String?
        public var address: String?
        public var address2: String?
        public var city: String?
        public var state: String?
        public var zip: String?
        public var country: String?

        public init(
            username: String? = nil,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            userType: TwilioSendGridContracts3.V3.Teammates.Reply.List.Result.UserType? = nil,
            isAdmin: Bool? = nil,
            phone: String? = nil,
            website: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.username = username
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.userType = userType
            self.isAdmin = isAdmin
            self.phone = phone
            self.website = website
            self.address = address
            self.address2 = address2
            self.city = city
            self.state = state
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.Get.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "owner": .owner
            case "teammate": .teammate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .owner: "owner"
        case .teammate: "teammate"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.Get {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case owner
        case teammate
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.Update.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "owner": .owner
            case "teammate": .teammate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .owner: "owner"
        case .teammate: "teammate"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Reply.Update {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case owner
        case teammate
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Teammates.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
