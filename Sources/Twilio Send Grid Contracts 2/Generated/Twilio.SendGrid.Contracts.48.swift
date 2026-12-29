public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func create(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Reply.Create
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/campaigns"
        \.campaignId
        "schedules/test"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var to: Coder::Coder.Text<Email::Email.Address>

        public init(to: Coder::Coder.Text<Email::Email.Address>) {
            self.to = to
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var to: String

        public init(to: String) {
            self.to = to
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
