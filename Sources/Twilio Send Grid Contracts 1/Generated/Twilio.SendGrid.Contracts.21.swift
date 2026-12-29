public import Coder
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Messages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func create(_ query: TwilioSendGridContracts1.V3.Messages.Download.Request.CreateQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Download.Reply.Create
            func get(downloadUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Download.Reply.Get
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Download: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Messages.Download.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/messages/download"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Messages.Download.Request.CreateQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Download.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/messages/download"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension TwilioSendGridContracts1.V3.Messages.Download {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Messages.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var query: String?

        public init(query: String? = nil) {
            self.query = query
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Download {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Messages.Download.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var message: String?

        public init(status: String? = nil, message: String? = nil) {
            self.status = status
            self.message = message
        }
    }
}

extension TwilioSendGridContracts1.V3.Messages.Download.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var presignedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(presignedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.presignedUrl = presignedUrl
        }
    }
}
