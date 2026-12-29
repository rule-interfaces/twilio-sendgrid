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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(sgMessageId: String, _ query: TwilioSendGridContracts3.V3.Logs.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EmailLogsGetMessageByIdResponse
            func search(_ request: TwilioSendGridContracts3.V3.Logs.Request.Search) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EmailLogsGetMessagesByFilterResponse
        }
    }
}

extension TwilioSendGridContracts3.V3.Logs: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/logs"
        \.sgMessageId
        HTTP.Query.form(TwilioSendGridContracts3.V3.Logs.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Logs.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/logs"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Logs.Request.Search.self)
    }
}

extension TwilioSendGridContracts3.V3.Logs {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subuser: String?

        public init(subuser: String? = nil) {
            self.subuser = subuser
        }
    }
}

extension TwilioSendGridContracts3.V3.Logs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var limit: Int64?
        public var subusers: [String]?

        public init(query: String? = nil, limit: Int64? = nil, subusers: [String]? = nil) {
            self.query = query
            self.limit = limit
            self.subusers = subusers
        }
    }
}
