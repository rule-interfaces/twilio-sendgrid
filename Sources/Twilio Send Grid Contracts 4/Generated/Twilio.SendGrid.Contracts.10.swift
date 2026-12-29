public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension TwilioSendGridContracts4.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VerifiedSenders: VerifiedSenders.Interface, Sendable {
        public protocol Interface {
            var domains: TwilioSendGridContracts4.V3.VerifiedSenders.Domains { get }
            var resend: TwilioSendGridContracts4.V3.VerifiedSenders.Resend { get }
            var stepsCompleted: TwilioSendGridContracts4.V3.VerifiedSenders.StepsCompleted { get }
            var verify: TwilioSendGridContracts4.V3.VerifiedSenders.Verify { get }
            func list(_ query: TwilioSendGridContracts4.V3.VerifiedSenders.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.VerifiedSenders.Reply.List
            func create(_ request: TwilioSendGridContracts4.V3.VerifiedSenders.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.VerifiedSenderResponse
            func update(id: String, _ request: TwilioSendGridContracts4.V3.VerifiedSenders.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.VerifiedSenderResponse
            func delete(id: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders: HTTP.Interface {}

extension TwilioSendGridContracts4.V3.VerifiedSenders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/verified_senders"
        HTTP.Query.form(TwilioSendGridContracts4.V3.VerifiedSenders.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/verified_senders"
        HTTP.Body.json(TwilioSendGridContracts4.V3.VerifiedSenders.Request.Create.self)
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/verified_senders"
        \.id
        HTTP.Body.json(TwilioSendGridContracts4.V3.VerifiedSenders.Request.Update.self)
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/verified_senders"
        \.id
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders {
    public enum Request {}
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Double?
        @Named("lastSeenID")
        public var lastSeenId: Double?
        public var id: Int64?

        public init(limit: Double? = nil, lastSeenId: Double? = nil, id: Int64? = nil) {
            self.limit = limit
            self.lastSeenId = lastSeenId
            self.id = id
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var fromEmail: Coder::Coder.Text<Email::Email.Address>
        public var replyTo: Coder::Coder.Text<Email::Email.Address>
        public var fromName: String?
        public var replyToName: String?
        public var address: String?
        public var address2: String?
        public var state: String?
        public var city: String?
        public var zip: String?
        public var country: String?

        public init(
            nickname: String,
            fromEmail: Coder::Coder.Text<Email::Email.Address>,
            replyTo: Coder::Coder.Text<Email::Email.Address>,
            fromName: String? = nil,
            replyToName: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            state: String? = nil,
            city: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.nickname = nickname
            self.fromEmail = fromEmail
            self.replyTo = replyTo
            self.fromName = fromName
            self.replyToName = replyToName
            self.address = address
            self.address2 = address2
            self.state = state
            self.city = city
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var nickname: String
        public var fromEmail: Coder::Coder.Text<Email::Email.Address>
        public var replyTo: Coder::Coder.Text<Email::Email.Address>
        public var fromName: String?
        public var replyToName: String?
        public var address: String?
        public var address2: String?
        public var state: String?
        public var city: String?
        public var zip: String?
        public var country: String?

        public init(
            nickname: String,
            fromEmail: Coder::Coder.Text<Email::Email.Address>,
            replyTo: Coder::Coder.Text<Email::Email.Address>,
            fromName: String? = nil,
            replyToName: String? = nil,
            address: String? = nil,
            address2: String? = nil,
            state: String? = nil,
            city: String? = nil,
            zip: String? = nil,
            country: String? = nil
        ) {
            self.nickname = nickname
            self.fromEmail = fromEmail
            self.replyTo = replyTo
            self.fromName = fromName
            self.replyToName = replyToName
            self.address = address
            self.address2 = address2
            self.state = state
            self.city = city
            self.zip = zip
            self.country = country
        }
    }
}

extension TwilioSendGridContracts4.V3.VerifiedSenders {
    public enum Reply {}
}

extension TwilioSendGridContracts4.V3.VerifiedSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.SendGrid.VerifiedSenderResponse]?

        public init(results: [Twilio.SendGrid.VerifiedSenderResponse]? = nil) {
            self.results = results
        }
    }
}
