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

extension TwilioSendGridContracts2.V3.Marketing.Singlesends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.CreateQuery,
                _ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Reply.Create
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/singlesends/search"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.CreateQuery.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: [TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create.Status]?
        public var categories: [String]?

        public init(name: String? = nil, status: [TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create.Status]? = nil, categories: [String]? = nil) {
            self.name = name
            self.status = status
            self.categories = categories
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.SinglesendResponseShort]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McSinglesendsMetadata?

        public init(result: [Twilio.SendGrid.SinglesendResponseShort]? = nil, metadata: Twilio.SendGrid.McSinglesendsMetadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "triggered": .triggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .scheduled: "scheduled"
        case .triggered: "triggered"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case triggered
        case other(String)
    }
}
