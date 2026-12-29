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

extension TwilioSendGridContracts2.V3.SendIps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            var subusers: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers { get }
            func list(_ query: TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List
            func create(_ request: TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create
            func get(ip: String, _ query: TwilioSendGridContracts2.V3.SendIps.Ips.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Get
            func update(ip: String, _ request: TwilioSendGridContracts2.V3.SendIps.Ips.Request.Update) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Update
            func subusersBatchAdd(
                ip: String,
                _ request: TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchAdd
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.SubusersBatchAdd
            func subusersBatchDelete(ip: String, _ request: TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchDelete) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.SendIps.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/ips"
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/ips"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/ips"
        \.ip
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Ips.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/send_ips/ips"
        \.ip
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Ips.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchAdd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/ips"
        \.ip
        "subusers:batchAdd"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchAdd.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.SubusersBatchDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/ips"
        \.ip
        "subusers:batchDelete"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchDelete.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ip: String?
        public var limit: Int64?
        public var afterKey: Int64?
        public var beforeKey: String?
        public var isLeased: Bool?
        public var isEnabled: Bool?
        public var isParentAssigned: Bool?
        public var pool: String?
        public var startAddedAt: Int64?
        public var endAddedAt: Int64?
        public var region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery.Region?
        public var includeRegion: Bool?

        public init(
            ip: String? = nil,
            limit: Int64? = nil,
            afterKey: Int64? = nil,
            beforeKey: String? = nil,
            isLeased: Bool? = nil,
            isEnabled: Bool? = nil,
            isParentAssigned: Bool? = nil,
            pool: String? = nil,
            startAddedAt: Int64? = nil,
            endAddedAt: Int64? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery.Region? = nil,
            includeRegion: Bool? = nil
        ) {
            self.ip = ip
            self.limit = limit
            self.afterKey = afterKey
            self.beforeKey = beforeKey
            self.isLeased = isLeased
            self.isEnabled = isEnabled
            self.isParentAssigned = isParentAssigned
            self.pool = pool
            self.startAddedAt = startAddedAt
            self.endAddedAt = endAddedAt
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var isAutoWarmup: Bool
        public var isParentAssigned: Bool
        public var subusers: [String]?
        public var region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create.Region?
        public var includeRegion: Bool?

        public init(isAutoWarmup: Bool, isParentAssigned: Bool, subusers: [String]? = nil, region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create.Region? = nil, includeRegion: Bool? = nil) {
            self.isAutoWarmup = isAutoWarmup
            self.isParentAssigned = isParentAssigned
            self.subusers = subusers
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeRegion: Bool?

        public init(includeRegion: Bool? = nil) {
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isAutoWarmup: Bool?
        public var isParentAssigned: Bool?
        public var isEnabled: Bool?

        public init(isAutoWarmup: Bool? = nil, isParentAssigned: Bool? = nil, isEnabled: Bool? = nil) {
            self.isAutoWarmup = isAutoWarmup
            self.isParentAssigned = isParentAssigned
            self.isEnabled = isEnabled
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubusersBatchAdd: Hashable, Sendable, JSON.Coded {
        public var subusers: [String]

        public init(subusers: [String]) {
            self.subusers = subusers
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubusersBatchDelete: Hashable, Sendable, JSON.Coded {
        public var subusers: [String]

        public init(subusers: [String]) {
            self.subusers = subusers
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata?

        public init(result: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result]? = nil, metadata: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var isAutoWarmup: Bool?
        public var isParentAssigned: Bool?
        public var subusers: [String]?
        public var region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create.Region?

        public init(
            ip: String? = nil,
            isAutoWarmup: Bool? = nil,
            isParentAssigned: Bool? = nil,
            subusers: [String]? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create.Region? = nil
        ) {
            self.ip = ip
            self.isAutoWarmup = isAutoWarmup
            self.isParentAssigned = isParentAssigned
            self.subusers = subusers
            self.region = region
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var isParentAssigned: Bool?
        public var isAutoWarmup: Bool?
        public var pools: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Get.Pools]?
        public var addedAt: Int64?
        public var updatedAt: Int64?
        public var isEnabled: Bool?
        public var isLeased: Bool?
        public var region: String?

        public init(
            ip: String? = nil,
            isParentAssigned: Bool? = nil,
            isAutoWarmup: Bool? = nil,
            pools: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Get.Pools]? = nil,
            addedAt: Int64? = nil,
            updatedAt: Int64? = nil,
            isEnabled: Bool? = nil,
            isLeased: Bool? = nil,
            region: String? = nil
        ) {
            self.ip = ip
            self.isParentAssigned = isParentAssigned
            self.isAutoWarmup = isAutoWarmup
            self.pools = pools
            self.addedAt = addedAt
            self.updatedAt = updatedAt
            self.isEnabled = isEnabled
            self.isLeased = isLeased
            self.region = region
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var isAutoWarmup: Bool?
        public var isParentAssigned: Bool?
        public var isEnabled: Bool?

        public init(ip: String? = nil, isAutoWarmup: Bool? = nil, isParentAssigned: Bool? = nil, isEnabled: Bool? = nil) {
            self.ip = ip
            self.isAutoWarmup = isAutoWarmup
            self.isParentAssigned = isParentAssigned
            self.isEnabled = isEnabled
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubusersBatchAdd: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var subusers: [String]?

        public init(ip: String? = nil, subusers: [String]? = nil) {
            self.ip = ip
            self.subusers = subusers
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery.Region {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case eu
        case us
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pools: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?

        public init(name: String? = nil, id: String? = nil) {
            self.name = name
            self.id = id
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case us
        case eu
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var afterKey: String?
        public var beforeKey: String?
        public var ip: String?
        public var isLeased: Bool?
        public var isEnabled: Bool?
        public var isParentAssigned: Bool?
        public var pool: String?
        public var startAddedAt: String?
        public var endAddedAt: String?
        public var limit: String?
        public var region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams.Region?
        public var includeRegion: String?

        public init(
            afterKey: String? = nil,
            beforeKey: String? = nil,
            ip: String? = nil,
            isLeased: Bool? = nil,
            isEnabled: Bool? = nil,
            isParentAssigned: Bool? = nil,
            pool: String? = nil,
            startAddedAt: String? = nil,
            endAddedAt: String? = nil,
            limit: String? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams.Region? = nil,
            includeRegion: String? = nil
        ) {
            self.afterKey = afterKey
            self.beforeKey = beforeKey
            self.ip = ip
            self.isLeased = isLeased
            self.isEnabled = isEnabled
            self.isParentAssigned = isParentAssigned
            self.pool = pool
            self.startAddedAt = startAddedAt
            self.endAddedAt = endAddedAt
            self.limit = limit
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var pools: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result.Pools]?
        public var isAutoWarmup: Bool?
        public var isParentAssigned: Bool?
        public var updatedAt: Int64?
        public var isEnabled: Bool?
        public var isLeased: Bool?
        public var addedAt: Int64?
        public var region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result.Region?

        public init(
            ip: String? = nil,
            pools: [TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result.Pools]? = nil,
            isAutoWarmup: Bool? = nil,
            isParentAssigned: Bool? = nil,
            updatedAt: Int64? = nil,
            isEnabled: Bool? = nil,
            isLeased: Bool? = nil,
            addedAt: Int64? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Result.Region? = nil
        ) {
            self.ip = ip
            self.pools = pools
            self.isAutoWarmup = isAutoWarmup
            self.isParentAssigned = isParentAssigned
            self.updatedAt = updatedAt
            self.isEnabled = isEnabled
            self.isLeased = isLeased
            self.addedAt = addedAt
            self.region = region
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams?

        public init(nextParams: TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List.Metadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pools: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
