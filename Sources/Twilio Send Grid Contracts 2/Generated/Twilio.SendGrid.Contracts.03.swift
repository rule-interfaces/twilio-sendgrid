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
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Count: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/contacts/count"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Count {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var contactCount: Int64
        public var billableCount: Int64?
        public var billableBreakdown: TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply.Get.BillableBreakdown?

        public init(contactCount: Int64, billableCount: Int64? = nil, billableBreakdown: TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply.Get.BillableBreakdown? = nil) {
            self.contactCount = contactCount
            self.billableCount = billableCount
            self.billableBreakdown = billableBreakdown
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableBreakdown: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var breakdown: JSON?

        public init(total: Int64? = nil, breakdown: JSON? = nil) {
            self.total = total
            self.breakdown = breakdown
        }
    }
}
