public import Coder
public import Form
import Form_IETF_RFC_791
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_791
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_791
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Partners.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ips: Ips.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.GetQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get
            func create(
                accountId: String,
                _ request: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create
            func delete(accountId: String, _ request: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Delete) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partners/accounts"
        \.accountId
        "ips"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/partners/accounts"
        \.accountId
        "ips"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/partners/accounts"
        \.accountId
        "ips"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Delete.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>?

        public init(limit: Int64? = nil, offset: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create.Region

        public init(count: Int64, region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create.Region) {
            self.count = count
            self.region = region
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]

        public init(ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]) {
            self.ips = ips
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result]
        public var pages: Twilio.SendGrid.IpProvisioningPagination

        public init(result: [TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result], pages: Twilio.SendGrid.IpProvisioningPagination) {
            self.result = result
            self.pages = pages
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]
        public var region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create.Region

        public init(ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>], region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create.Region) {
            self.ips = ips
            self.region = region
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result.Region {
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

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>
        public var region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result.Region

        public init(ip: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>, region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get.Result.Region) {
            self.ip = ip
            self.region = region
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create.Region {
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

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create.Region {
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

extension TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case us
        case other(String)
    }
}
