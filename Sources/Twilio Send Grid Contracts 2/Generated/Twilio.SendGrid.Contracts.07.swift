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
    public struct Identifiers: Identifiers.Interface, Sendable {
        public protocol Interface {
            func get(
                identifierType: String,
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Request.Get
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/contacts/search/identifiers"
        \.identifierType
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Request.Get.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var identifiers: [String]

        public init(identifiers: [String]) {
            self.identifiers = identifiers
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [String: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply.Get.Result]?

        public init(result: [String: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply.Get.Result]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var contact: Twilio.SendGrid.ContactDetails3?
        public var error: String?

        public init(contact: Twilio.SendGrid.ContactDetails3? = nil, error: String? = nil) {
            self.contact = contact
            self.error = error
        }
    }
}
