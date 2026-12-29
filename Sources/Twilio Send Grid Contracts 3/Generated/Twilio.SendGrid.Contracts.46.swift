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

extension TwilioSendGridContracts3.V3.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reputations: Reputations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioSendGridContracts3.V3.Subusers.Reputations.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Subusers.Reputations.Reply.List]
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Reputations: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Reputations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers/reputations"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Subusers.Reputations.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Reputations {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Reputations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var usernames: String?

        public init(usernames: String? = nil) {
            self.usernames = usernames
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Reputations {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Subusers.Reputations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var reputation: Double
        public var username: String

        public init(reputation: Double, username: String) {
            self.reputation = reputation
            self.username = username
        }
    }
}
