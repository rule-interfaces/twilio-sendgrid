public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Whitelabel.Dns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Request.Create) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Dns.Email: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/dns/email"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Dns.Email {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var linkId: Int64
        public var domainId: Int64
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var message: String?

        public init(linkId: Int64, domainId: Int64, email: Coder::Coder.Text<Email::Email.Address>, message: String? = nil) {
            self.linkId = linkId
            self.domainId = domainId
            self.email = email
            self.message = message
        }
    }
}
