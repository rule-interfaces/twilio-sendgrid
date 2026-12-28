public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostSsoTeammates201: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var isAdmin: Bool?
        public var isSso: Bool?
        public var scopes: [String]?
        public var hasRestrictedSubuserAccess: Bool?
        public var subuserAccess: [Twilio.SendGrid.PostSsoTeammates201.SubuserAccess]?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            isAdmin: Bool? = nil,
            isSso: Bool? = nil,
            scopes: [String]? = nil,
            hasRestrictedSubuserAccess: Bool? = nil,
            subuserAccess: [Twilio.SendGrid.PostSsoTeammates201.SubuserAccess]? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.isAdmin = isAdmin
            self.isSso = isSso
            self.scopes = scopes
            self.hasRestrictedSubuserAccess = hasRestrictedSubuserAccess
            self.subuserAccess = subuserAccess
        }
    }
}

extension Twilio.SendGrid.PostSsoTeammates201.SubuserAccess.PermissionType {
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

extension Twilio.SendGrid.PostSsoTeammates201.SubuserAccess {
    public enum PermissionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case restricted
        case other(String)
    }
}

extension Twilio.SendGrid.PostSsoTeammates201 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserAccess: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var username: String?
        public var email: String?
        public var disabled: Bool?
        public var permissionType: Twilio.SendGrid.PostSsoTeammates201.SubuserAccess.PermissionType?
        public var scopes: [String]?

        public init(
            id: Int64? = nil,
            username: String? = nil,
            email: String? = nil,
            disabled: Bool? = nil,
            permissionType: Twilio.SendGrid.PostSsoTeammates201.SubuserAccess.PermissionType? = nil,
            scopes: [String]? = nil
        ) {
            self.id = id
            self.username = username
            self.email = email
            self.disabled = disabled
            self.permissionType = permissionType
            self.scopes = scopes
        }
    }
}
