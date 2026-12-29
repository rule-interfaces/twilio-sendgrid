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

extension TwilioSendGridContracts2.V3.SendIps.Pools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func list(
                poolid: String,
                _ query: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/pools"
        \.poolid
        "ips"
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var afterKey: Int64?
        public var includeRegion: Bool?

        public init(limit: Int64? = nil, afterKey: Int64? = nil, includeRegion: Bool? = nil) {
            self.limit = limit
            self.afterKey = afterKey
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Metadata?

        public init(result: [TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result]? = nil, metadata: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Metadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result.Region {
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

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result {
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

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var afterKey: String?
        public var limit: String?
        public var includeRegion: String?

        public init(afterKey: String? = nil, limit: String? = nil, includeRegion: String? = nil) {
            self.afterKey = afterKey
            self.limit = limit
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ip: String?
        public var region: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result.Region?
        public var pools: [TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result.Pools]?

        public init(
            ip: String? = nil,
            region: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result.Region? = nil,
            pools: [TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Result.Pools]? = nil
        ) {
            self.ip = ip
            self.region = region
            self.pools = pools
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Metadata.NextParams?

        public init(nextParams: TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List.Metadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}
