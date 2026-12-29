public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var batch: TwilioSendGridContracts2.V3.Marketing.Contacts.Batch { get }
            var count: TwilioSendGridContracts2.V3.Marketing.Contacts.Count { get }
            var exports: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports { get }
            var imports: TwilioSendGridContracts2.V3.Marketing.Contacts.Imports { get }
            var search: TwilioSendGridContracts2.V3.Marketing.Contacts.Search { get }
            var identifiers: TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers { get }
            func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.Get
            func addOrUpdate(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Request.AddOrUpdate
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.AddOrUpdate
            func delete(
                _ query: TwilioSendGridContracts2.V3.Marketing.Contacts.Request.DeleteQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.Delete
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactDetails3
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/contacts"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.AddOrUpdate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/marketing/contacts"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Request.AddOrUpdate.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/contacts"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Contacts.Request.DeleteQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/marketing/contacts/count", "v3/marketing/contacts/exports")
        "v3/marketing/contacts"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddOrUpdate: Hashable, Sendable, JSON.Coded {
        public var contacts: [Twilio.SendGrid.ContactRequest]
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(contacts: [Twilio.SendGrid.ContactRequest], listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) {
            self.contacts = contacts
            self.listIds = listIds
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var deleteAllContacts: String?
        public var ids: String?

        public init(deleteAllContacts: String? = nil, ids: String? = nil) {
            self.deleteAllContacts = deleteAllContacts
            self.ids = ids
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.ContactDetails3]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?
        public var contactCount: Int64?

        public init(result: [Twilio.SendGrid.ContactDetails3]? = nil, metadata: Twilio.SendGrid.SelfMetadata? = nil, contactCount: Int64? = nil) {
            self.result = result
            self.metadata = metadata
            self.contactCount = contactCount
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddOrUpdate: Hashable, Sendable, JSON.Coded {
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var jobId: JSON

        public init(jobId: JSON) {
            self.jobId = jobId
        }
    }
}
