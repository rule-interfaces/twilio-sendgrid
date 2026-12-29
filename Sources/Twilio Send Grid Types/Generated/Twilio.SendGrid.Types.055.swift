public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactdbCustomFieldId2xx: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Twilio.SendGrid.ContactdbCustomFieldId2xx.TypeValue?
        public var id: Double?

        public init(name: String? = nil, type: Twilio.SendGrid.ContactdbCustomFieldId2xx.TypeValue? = nil, id: Double? = nil) {
            self.name = name
            self.type = type
            self.id = id
        }
    }
}

extension Twilio.SendGrid.ContactdbCustomFieldId2xx.TypeValue {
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

extension Twilio.SendGrid.ContactdbCustomFieldId2xx {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case date
        case text
        case number
        case other(String)
    }
}
