public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserCredits: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.SendGrid.SubuserCredits.TypeValue
        public var resetFrequency: Twilio.SendGrid.SubuserCredits.ResetFrequency
        public var remain: Int64?
        public var total: Int64?
        public var used: Int64?

        public init(type: Twilio.SendGrid.SubuserCredits.TypeValue, resetFrequency: Twilio.SendGrid.SubuserCredits.ResetFrequency, remain: Int64? = nil, total: Int64? = nil, used: Int64? = nil) {
            self.type = type
            self.resetFrequency = resetFrequency
            self.remain = remain
            self.total = total
            self.used = used
        }
    }
}

extension Twilio.SendGrid.SubuserCredits.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unlimited": .unlimited
            case "recurring": .recurring
            case "nonrecurring": .nonrecurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlimited: "unlimited"
        case .recurring: "recurring"
        case .nonrecurring: "nonrecurring"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SubuserCredits.ResetFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "weekly": .weekly
            case "daily": .daily
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .weekly: "weekly"
        case .daily: "daily"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SubuserCredits {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlimited
        case recurring
        case nonrecurring
        case other(String)
    }
}

extension Twilio.SendGrid.SubuserCredits {
    public enum ResetFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case weekly
        case daily
        case other(String)
    }
}
