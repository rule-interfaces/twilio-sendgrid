public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EngagementUrlOffset: Hashable, Sendable, JSON.Coded {
        public var index: Int64?
        public var type: Twilio.SendGrid.EngagementUrlOffset.TypeValue?

        public init(index: Int64? = nil, type: Twilio.SendGrid.EngagementUrlOffset.TypeValue? = nil) {
            self.index = index
            self.type = type
        }
    }
}

extension Twilio.SendGrid.EngagementUrlOffset.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "text": .text
            case "header": .header
            case "amp": .amp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .text: "text"
        case .header: "header"
        case .amp: "amp"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.EngagementUrlOffset {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case text
        case header
        case amp
        case other(String)
    }
}
