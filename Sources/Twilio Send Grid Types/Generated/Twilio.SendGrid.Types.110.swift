public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbTestSummary: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.SendGrid.AbTestSummary.TypeValue
        public var winnerCriteria: Twilio.SendGrid.AbTestSummary.WinnerCriteria
        public var testPercentage: Int64
        public var duration: String
        public var winningTemplateId: String
        public var winnerSelectedAt: String?
        public var expirationDate: String?

        public init(
            type: Twilio.SendGrid.AbTestSummary.TypeValue,
            winnerCriteria: Twilio.SendGrid.AbTestSummary.WinnerCriteria,
            testPercentage: Int64,
            duration: String,
            winningTemplateId: String,
            winnerSelectedAt: String? = nil,
            expirationDate: String? = nil
        ) {
            self.type = type
            self.winnerCriteria = winnerCriteria
            self.testPercentage = testPercentage
            self.duration = duration
            self.winningTemplateId = winningTemplateId
            self.winnerSelectedAt = winnerSelectedAt
            self.expirationDate = expirationDate
        }
    }
}

extension Twilio.SendGrid.AbTestSummary.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subject": .subject
            case "content": .content
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "subject"
        case .content: "content"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.AbTestSummary.WinnerCriteria {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "click": .click
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .click: "click"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.AbTestSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case content
        case other(String)
    }
}

extension Twilio.SendGrid.AbTestSummary {
    public enum WinnerCriteria: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case click
        case manual
        case other(String)
    }
}
