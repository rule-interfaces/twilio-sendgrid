public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Partners.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningStateRead
            func replace(accountId: String, _ request: TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/partners/accounts"
        \.accountId
        "state"
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/partners/accounts"
        \.accountId
        "state"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace.self)
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace.State

        public init(state: TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace.State) {
            self.state = state
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "deactivated": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .deactivated: "deactivated"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case deactivated
        case other(String)
    }
}
