public import Coder
public import Email
import Email_Form
import Email_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teammates: Teammates.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PostSsoTeammates201
            func update(
                username: Coder::Coder.Text<Email::Email.Address>,
                _ request: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PatchSsoTeammates200
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sso/teammates"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/sso/teammates"
        HTTP.Segment.form(Coder::Coder.Text<Email::Email.Address>.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var firstName: String
        public var lastName: String
        public var isAdmin: Bool?
        public var persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.Persona?
        public var scopes: [String]?
        public var hasRestrictedSubuserAccess: Bool?
        public var subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess]?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            firstName: String,
            lastName: String,
            isAdmin: Bool? = nil,
            persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.Persona? = nil,
            scopes: [String]? = nil,
            hasRestrictedSubuserAccess: Bool? = nil,
            subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess]? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.isAdmin = isAdmin
            self.persona = persona
            self.scopes = scopes
            self.hasRestrictedSubuserAccess = hasRestrictedSubuserAccess
            self.subuserAccess = subuserAccess
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var firstName: String
        public var lastName: String
        public var isAdmin: Bool?
        public var persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.Persona?
        public var scopes: [String]?
        public var hasRestrictedSubuserAccess: Bool?
        public var subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess]?

        public init(
            firstName: String,
            lastName: String,
            isAdmin: Bool? = nil,
            persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.Persona? = nil,
            scopes: [String]? = nil,
            hasRestrictedSubuserAccess: Bool? = nil,
            subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.isAdmin = isAdmin
            self.persona = persona
            self.scopes = scopes
            self.hasRestrictedSubuserAccess = hasRestrictedSubuserAccess
            self.subuserAccess = subuserAccess
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.Persona {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountant": .accountant
            case "developer": .developer
            case "marketer": .marketer
            case "observer": .observer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountant: "accountant"
        case .developer: "developer"
        case .marketer: "marketer"
        case .observer: "observer"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess.PermissionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess {
    public enum PermissionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case restricted
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create {
    public enum Persona: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountant
        case developer
        case marketer
        case observer
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserAccess: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var permissionType: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess.PermissionType
        public var scopes: [String]?

        public init(id: Int64, permissionType: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess.PermissionType, scopes: [String]? = nil) {
            self.id = id
            self.permissionType = permissionType
            self.scopes = scopes
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.Persona {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accountant": .accountant
            case "developer": .developer
            case "marketer": .marketer
            case "observer": .observer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountant: "accountant"
        case .developer: "developer"
        case .marketer: "marketer"
        case .observer: "observer"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess.PermissionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess {
    public enum PermissionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case restricted
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update {
    public enum Persona: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountant
        case developer
        case marketer
        case observer
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserAccess: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var permissionType: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess.PermissionType
        public var scopes: [String]?

        public init(id: Int64, permissionType: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess.PermissionType, scopes: [String]? = nil) {
            self.id = id
            self.permissionType = permissionType
            self.scopes = scopes
        }
    }
}
