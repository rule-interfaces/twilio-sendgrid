public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Emails: Emails.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Request.Get
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/contacts/search/emails"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Request.Get.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var emails: [String]
        public var phoneNumberId: String?
        public var externalId: String?
        public var anonymousId: String?

        public init(emails: [String], phoneNumberId: String? = nil, externalId: String? = nil, anonymousId: String? = nil) {
            self.emails = emails
            self.phoneNumberId = phoneNumberId
            self.externalId = externalId
            self.anonymousId = anonymousId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: JSON?

        public init(result: JSON? = nil) {
            self.result = result
        }
    }
}
