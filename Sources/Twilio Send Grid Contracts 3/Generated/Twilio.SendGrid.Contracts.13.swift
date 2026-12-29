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

extension TwilioSendGridContracts3.V3.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Erasejob: Erasejob.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.RecipientsDataErasureJobId
        }
    }
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/recipients/erasejob"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddresses: [String]

        public init(emailAddresses: [String]) {
            self.emailAddresses = emailAddresses
        }
    }
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Recipients.Erasejob.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
