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

extension TwilioSendGridContracts2.V3.Marketing.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var count: TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count { get }
            func delete(
                id: String,
                _ query: TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Request.DeleteQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Reply.Delete
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/lists"
        \.id
        "contacts"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Request.DeleteQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var contactIds: String

        public init(contactIds: String) {
            self.contactIds = contactIds
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}
