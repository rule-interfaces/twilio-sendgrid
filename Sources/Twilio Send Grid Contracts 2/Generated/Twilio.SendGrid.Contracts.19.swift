public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Singlesends {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedule: Schedule.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Reply.Create
            func delete(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendSchedule
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/marketing/singlesends"
        \.id
        "schedule"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/singlesends"
        \.id
        "schedule"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.sendAt = sendAt
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?

        public init(sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: String? = nil) {
            self.sendAt = sendAt
            self.status = status
        }
    }
}
