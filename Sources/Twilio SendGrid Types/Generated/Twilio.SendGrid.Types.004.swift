public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountProvisioningStateRead: Hashable, Sendable, JSON.Coded {
        public var state: Twilio.SendGrid.AccountProvisioningStateRead.State

        public init(state: Twilio.SendGrid.AccountProvisioningStateRead.State) {
            self.state = state
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningStateRead.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activated": .activated
            case "deactivated": .deactivated
            case "suspended": .suspended
            case "banned": .banned
            case "indeterminate": .indeterminate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activated: "activated"
        case .deactivated: "deactivated"
        case .suspended: "suspended"
        case .banned: "banned"
        case .indeterminate: "indeterminate"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.AccountProvisioningStateRead {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activated
        case deactivated
        case suspended
        case banned
        case indeterminate
        case other(String)
    }
}
