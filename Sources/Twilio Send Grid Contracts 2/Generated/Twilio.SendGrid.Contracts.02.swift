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
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Request.Get
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Reply.Get
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/contacts/batch"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Request.Get.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ids: [String]

        public init(ids: [String]) {
            self.ids = ids
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.ContactDetails3]?

        public init(result: [Twilio.SendGrid.ContactDetails3]? = nil) {
            self.result = result
        }
    }
}
