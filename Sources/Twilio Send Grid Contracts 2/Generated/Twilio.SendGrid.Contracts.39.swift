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
    public struct Pools: Pools.Interface, Sendable {
        public protocol Interface {
            var ips: TwilioSendGridContracts2.V3.SendIps.Pools.Ips { get }
            func list(_ query: TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List
            func create(_ request: TwilioSendGridContracts2.V3.SendIps.Pools.Request.Create) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Create
            func get(poolid: String, _ query: TwilioSendGridContracts2.V3.SendIps.Pools.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get
            func replace(
                poolid: String,
                _ request: TwilioSendGridContracts2.V3.SendIps.Pools.Request.Replace
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Replace
            func delete(poolid: String) async throws(Twilio.SendGrid.Failure)
            func ipsBatchAdd(
                poolid: String,
                _ request: TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchAdd
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.IpsBatchAdd
            func ipsBatchDelete(poolid: String, _ request: TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchDelete) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.SendIps.Pools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/pools"
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/pools"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Pools.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/pools"
        \.poolid
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Pools.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/send_ips/pools"
        \.poolid
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Pools.Request.Replace.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/send_ips/pools"
        \.poolid
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchAdd: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/pools"
        \.poolid
        "ips:batchAdd"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchAdd.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.IpsBatchDelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/send_ips/pools"
        \.poolid
        "ips:batchDelete"
        HTTP.Body.json(TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchDelete.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var afterKey: Int64?
        public var ip: String?
        public var region: TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery.Region?
        public var includeRegion: Bool?

        public init(limit: Int64? = nil, afterKey: Int64? = nil, ip: String? = nil, region: TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery.Region? = nil, includeRegion: Bool? = nil) {
            self.limit = limit
            self.afterKey = afterKey
            self.ip = ip
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ips: [String]?

        public init(name: String, ips: [String]? = nil) {
            self.name = name
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeRegion: Bool?

        public init(includeRegion: Bool? = nil) {
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpsBatchAdd: Hashable, Sendable, JSON.Coded {
        public var ips: [String]

        public init(ips: [String]) {
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpsBatchDelete: Hashable, Sendable, JSON.Coded {
        public var ips: [String]

        public init(ips: [String]) {
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata?

        public init(result: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result]? = nil, metadata: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var ips: [String]?

        public init(name: String? = nil, id: String? = nil, ips: [String]? = nil) {
            self.name = name
            self.id = id
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var ipsPreview: [String]?
        public var totalIpCount: Int64?
        public var ipCountByRegion: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion]?

        public init(
            name: String? = nil,
            id: String? = nil,
            ipsPreview: [String]? = nil,
            totalIpCount: Int64? = nil,
            ipCountByRegion: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion]? = nil
        ) {
            self.name = name
            self.id = id
            self.ipsPreview = ipsPreview
            self.totalIpCount = totalIpCount
            self.ipCountByRegion = ipCountByRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?

        public init(name: String? = nil, id: String? = nil) {
            self.name = name
            self.id = id
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpsBatchAdd: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var ips: [String]?

        public init(name: String? = nil, id: String? = nil, ips: [String]? = nil) {
            self.name = name
            self.id = id
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery.Region {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case eu
        case us
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result.Regions {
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

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams.Region {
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

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case us
        case eu
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var afterKey: String?
        public var ip: String?
        public var limit: String?
        public var region: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams.Region?
        public var includeRegion: String?

        public init(
            afterKey: String? = nil,
            ip: String? = nil,
            limit: String? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams.Region? = nil,
            includeRegion: String? = nil
        ) {
            self.afterKey = afterKey
            self.ip = ip
            self.limit = limit
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var id: String?
        public var regions: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result.Regions]?
        public var ipsPreview: [String]?
        public var totalIpCount: Int64?

        public init(
            name: String? = nil,
            id: String? = nil,
            regions: [TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Result.Regions]? = nil,
            ipsPreview: [String]? = nil,
            totalIpCount: Int64? = nil
        ) {
            self.name = name
            self.id = id
            self.regions = regions
            self.ipsPreview = ipsPreview
            self.totalIpCount = totalIpCount
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams?

        public init(nextParams: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List.Metadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpCountByRegion: Hashable, Sendable, JSON.Coded {
        public var region: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion.Region?
        public var count: Int64?

        public init(region: TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get.IpCountByRegion.Region? = nil, count: Int64? = nil) {
            self.region = region
            self.count = count
        }
    }
}
