import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Campaigns.Schedules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Now: Now.Interface, Sendable {
        public protocol Interface {
            func create(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request.CreateHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Reply.Create
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/campaigns"
        \.campaignId
        "schedules/now"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request.CreateHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var status: String

        public init(id: Int64, status: String) {
            self.id = id
            self.status = status
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
