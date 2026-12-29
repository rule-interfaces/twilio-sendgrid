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
import JSON
public import Twilio_Send_Grid_Mail_Types

extension TwilioSendGridMailContracts.API.V3.Mail {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.CreateHeaders) async throws(Twilio.SendGrid.Mail.Failure) -> Twilio.SendGrid.Mail.MailBatchResponse
            func get(batchId: String, _ headers: TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.GetHeaders) async throws(Twilio.SendGrid.Mail.Failure) -> Twilio.SendGrid.Mail.MailBatchResponse
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch: HTTP.Interface {}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/mail/batch"
        HTTP.Header.record(TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.CreateHeaders.self)
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/mail/batch"
        \.batchId
        HTTP.Header.record(TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.GetHeaders.self)
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch {
    public enum Request {}
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridMailContracts.API.V3.Mail.Batch.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
