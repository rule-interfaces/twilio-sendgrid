public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/lists"
        \.id
        "contacts/count"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var contactCount: Int64?
        public var billableCount: Int64?

        public init(contactCount: Int64? = nil, billableCount: Int64? = nil) {
            self.contactCount = contactCount
            self.billableCount = billableCount
        }
    }
}
