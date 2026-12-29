public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subusers: Subusers.Interface, Sendable {
        public protocol Interface {
            var websiteAccess: TwilioSendGridContracts3.V3.Subusers.WebsiteAccess { get }
            var credits: TwilioSendGridContracts3.V3.Subusers.Credits { get }
            var ips: TwilioSendGridContracts3.V3.Subusers.Ips { get }
            var stats: TwilioSendGridContracts3.V3.Subusers.Stats { get }
            var reputations: TwilioSendGridContracts3.V3.Subusers.Reputations { get }
            func list(_ query: TwilioSendGridContracts3.V3.Subusers.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.Subuser]
            func create(_ request: TwilioSendGridContracts3.V3.Subusers.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserPost
            func update(subuserName: String, _ request: TwilioSendGridContracts3.V3.Subusers.Request.Update) async throws(Twilio.SendGrid.Failure)
            func delete(subuserName: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/subusers"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Subusers.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/subusers"
        \.subuserName
        HTTP.Body.json(TwilioSendGridContracts3.V3.Subusers.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/subusers"
        \.subuserName
    }
}

extension TwilioSendGridContracts3.V3.Subusers {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var username: String?
        public var limit: Int64?
        public var region: TwilioSendGridContracts3.V3.Subusers.Request.ListQuery.Region?
        public var includeRegion: Bool?
        public var offset: Int64?

        public init(username: String? = nil, limit: Int64? = nil, region: TwilioSendGridContracts3.V3.Subusers.Request.ListQuery.Region? = nil, includeRegion: Bool? = nil, offset: Int64? = nil) {
            self.username = username
            self.limit = limit
            self.region = region
            self.includeRegion = includeRegion
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var password: String
        public var ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]
        public var region: TwilioSendGridContracts3.V3.Subusers.Request.Create.Region?
        public var includeRegion: Bool?

        public init(
            username: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            password: String,
            ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>],
            region: TwilioSendGridContracts3.V3.Subusers.Request.Create.Region? = nil,
            includeRegion: Bool? = nil
        ) {
            self.username = username
            self.email = email
            self.password = password
            self.ips = ips
            self.region = region
            self.includeRegion = includeRegion
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Request.ListQuery.Region {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Subusers.Request.ListQuery {
    public enum Region: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case global
        case eu
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case eu
        case other(String)
    }
}
