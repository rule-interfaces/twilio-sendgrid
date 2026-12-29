public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers.Credits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remaining: Remaining.Interface, Sendable {
        public protocol Interface {
            func update(subuserName: String, _ request: TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Remaining: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/subusers"
        \.subuserName
        "credits/remaining"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Remaining {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allocationUpdate: Int64

        public init(allocationUpdate: Int64) {
            self.allocationUpdate = allocationUpdate
        }
    }
}
