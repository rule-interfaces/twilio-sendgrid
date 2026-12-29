public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbCustomFieldIdValue: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Twilio.SendGrid.ContactdbCustomFieldIdValue.TypeValue?
        public var id: Double?
        public var value: String?

        public init(name: String? = nil, type: Twilio.SendGrid.ContactdbCustomFieldIdValue.TypeValue? = nil, id: Double? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.id = id
            self.value = value
        }
    }
}

extension Twilio.SendGrid.ContactdbCustomFieldIdValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "date": .date
            case "text": .text
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .date: "date"
        case .text: "text"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.ContactdbCustomFieldIdValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case date
        case text
        case number
        case other(String)
    }
}
