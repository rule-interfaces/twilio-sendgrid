public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbSegmentsConditions: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var value: String
        public var `operator`: Twilio.SendGrid.ContactdbSegmentsConditions.Operator
        public var andOr: Twilio.SendGrid.ContactdbSegmentsConditions.AndOr?

        public init(field: String, value: String, operator: Twilio.SendGrid.ContactdbSegmentsConditions.Operator, andOr: Twilio.SendGrid.ContactdbSegmentsConditions.AndOr? = nil) {
            self.field = field
            self.value = value
            self.`operator` = `operator`
            self.andOr = andOr
        }
    }
}

extension Twilio.SendGrid.ContactdbSegmentsConditions.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            case "lt": .lt
            case "gt": .gt
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .lt: "lt"
        case .gt: "gt"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.ContactdbSegmentsConditions.AndOr {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.ContactdbSegmentsConditions {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case lt
        case gt
        case contains
        case other(String)
    }
}

extension Twilio.SendGrid.ContactdbSegmentsConditions {
    public enum AndOr: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
