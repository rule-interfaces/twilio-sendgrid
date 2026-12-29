import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var emails: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails { get }
            var identifiers: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers { get }
            func create(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Reply.Create
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/contacts/search"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: String

        public init(query: String) {
            self.query = query
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var contactCount: Double
        public var result: [Twilio.SendGrid.ContactDetails3]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?

        public init(contactCount: Double, result: [Twilio.SendGrid.ContactDetails3]? = nil, metadata: Twilio.SendGrid.SelfMetadata? = nil) {
            self.contactCount = contactCount
            self.result = result
            self.metadata = metadata
        }
    }
}
