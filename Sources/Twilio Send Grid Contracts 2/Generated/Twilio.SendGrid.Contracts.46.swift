public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            var warmup: TwilioSendGridContracts2.V3.Ips.Warmup { get }
            var assigned: TwilioSendGridContracts2.V3.Ips.Assigned { get }
            var pools: TwilioSendGridContracts2.V3.Ips.Pools { get }
            var remaining: TwilioSendGridContracts2.V3.Ips.Remaining { get }
            func list(_ query: TwilioSendGridContracts2.V3.Ips.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Reply.List]
            func create(_ request: TwilioSendGridContracts2.V3.Ips.Request.Create) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Reply.Create
            func get(ipAddress: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Ips.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ips"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Ips.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ips"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/ips/assigned", "v3/ips/pools", "v3/ips/remaining", "v3/ips/warmup")
        "v3/ips"
        \.ipAddress
    }
}

extension TwilioSendGridContracts2.V3.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ip: String?
        public var excludeWhitelabels: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var subuser: String?
        public var sortByDirection: TwilioSendGridContracts2.V3.Ips.Request.ListQuery.SortByDirection?

        public init(
            ip: String? = nil,
            excludeWhitelabels: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            subuser: String? = nil,
            sortByDirection: TwilioSendGridContracts2.V3.Ips.Request.ListQuery.SortByDirection? = nil
        ) {
            self.ip = ip
            self.excludeWhitelabels = excludeWhitelabels
            self.limit = limit
            self.offset = offset
            self.subuser = subuser
            self.sortByDirection = sortByDirection
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var subusers: [String]?
        public var warmup: Bool?

        public init(count: Int64, subusers: [String]? = nil, warmup: Bool? = nil) {
            self.count = count
            self.subusers = subusers
            self.warmup = warmup
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var subusers: [String]
        public var pools: [String]
        public var warmup: Bool
        public var whitelabeled: Bool
        public var rdns: String?
        public var startDate: Double?
        public var assignedAt: Int64?

        public init(ip: String, subusers: [String], pools: [String], warmup: Bool, whitelabeled: Bool, rdns: String? = nil, startDate: Double? = nil, assignedAt: Int64? = nil) {
            self.ip = ip
            self.subusers = subusers
            self.pools = pools
            self.warmup = warmup
            self.whitelabeled = whitelabeled
            self.rdns = rdns
            self.startDate = startDate
            self.assignedAt = assignedAt
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ips: [TwilioSendGridContracts2.V3.Ips.Reply.Create.Ips]
        public var remainingIps: Int64
        public var warmup: Bool

        public init(ips: [TwilioSendGridContracts2.V3.Ips.Reply.Create.Ips], remainingIps: Int64, warmup: Bool) {
            self.ips = ips
            self.remainingIps = remainingIps
            self.warmup = warmup
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var subusers: [String]
        public var rdns: String
        public var pools: [String]
        public var warmup: Bool
        public var whitelabeled: Bool
        public var startDate: Int64?

        public init(ip: String, subusers: [String], rdns: String, pools: [String], warmup: Bool, whitelabeled: Bool, startDate: Int64? = nil) {
            self.ip = ip
            self.subusers = subusers
            self.rdns = rdns
            self.pools = pools
            self.warmup = warmup
            self.whitelabeled = whitelabeled
            self.startDate = startDate
        }
    }
}

extension TwilioSendGridContracts2.V3.Ips.Request.ListQuery.SortByDirection {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Ips.Request.ListQuery {
    public enum SortByDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension TwilioSendGridContracts2.V3.Ips.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ips: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var subusers: [String]

        public init(ip: String, subusers: [String]) {
            self.ip = ip
            self.subusers = subusers
        }
    }
}
