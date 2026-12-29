public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldDefinitionsResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var fieldType: Twilio.SendGrid.CustomFieldDefinitionsResponse.FieldType

        public init(id: String, name: String, fieldType: Twilio.SendGrid.CustomFieldDefinitionsResponse.FieldType) {
            self.id = id
            self.name = name
            self.fieldType = fieldType
        }
    }
}

extension Twilio.SendGrid.CustomFieldDefinitionsResponse.FieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Text": .text
            case "Number": .number
            case "Date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "Text"
        case .number: "Number"
        case .date: "Date"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.CustomFieldDefinitionsResponse {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}
