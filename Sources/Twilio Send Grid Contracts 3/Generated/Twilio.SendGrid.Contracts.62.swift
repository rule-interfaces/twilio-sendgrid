import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Teammates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubuserAccess: SubuserAccess.Interface, Sendable {
        public protocol Interface {
            func get(
                username: String,
                _ query: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Request.GetQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/teammates"
        \.username
        "subuser_access"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var afterSubuserId: Int64?
        public var limit: Int64?
        public var username: String?

        public init(afterSubuserId: Int64? = nil, limit: Int64? = nil, username: String? = nil) {
            self.afterSubuserId = afterSubuserId
            self.limit = limit
            self.username = username
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var hasRestrictedSubuserAccess: Bool?
        public var subuserAccess: [TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.Metadata?

        public init(
            hasRestrictedSubuserAccess: Bool? = nil,
            subuserAccess: [TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess]? = nil,
            metadata: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.Metadata? = nil
        ) {
            self.hasRestrictedSubuserAccess = hasRestrictedSubuserAccess
            self.subuserAccess = subuserAccess
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess.PermissionType {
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

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess {
    public enum PermissionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case restricted
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var afterSubuserId: Int64?
        public var username: String?

        public init(limit: Int64? = nil, afterSubuserId: Int64? = nil, username: String? = nil) {
            self.limit = limit
            self.afterSubuserId = afterSubuserId
            self.username = username
        }
    }
}

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserAccess: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var username: String?
        public var email: String?
        public var disabled: Bool?
        public var permissionType: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess.PermissionType?
        public var scopes: [String]?

        public init(
            id: Int64? = nil,
            username: String? = nil,
            email: String? = nil,
            disabled: Bool? = nil,
            permissionType: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.SubuserAccess.PermissionType? = nil,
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

extension TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.Metadata.NextParams?

        public init(nextParams: TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get.Metadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}
