import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FieldDefinitions: FieldDefinitions.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get
            func create(
                _ request: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create
            func update(
                customFieldId: String,
                _ request: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update
            func delete(customFieldId: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/field_definitions"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/field_definitions"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/field_definitions"
        \.customFieldId
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/field_definitions"
        \.customFieldId
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create.FieldType

        public init(name: String, fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create.FieldType) {
            self.name = name
            self.fieldType = fieldType
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var customFields: [Twilio.SendGrid.CustomFieldDefinitionsResponse]
        public var reservedFields: [TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields]
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McCustomFieldsMetadata?

        public init(
            customFields: [Twilio.SendGrid.CustomFieldDefinitionsResponse],
            reservedFields: [TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields],
            metadata: Twilio.SendGrid.McCustomFieldsMetadata? = nil
        ) {
            self.customFields = customFields
            self.reservedFields = reservedFields
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create.FieldType
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McCustomFieldsMetadata?

        public init(id: String, name: String, fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create.FieldType, metadata: Twilio.SendGrid.McCustomFieldsMetadata? = nil) {
            self.id = id
            self.name = name
            self.fieldType = fieldType
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update.FieldType
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McCustomFieldsMetadata?

        public init(id: String, name: String, fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update.FieldType, metadata: Twilio.SendGrid.McCustomFieldsMetadata? = nil) {
            self.id = id
            self.name = name
            self.fieldType = fieldType
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields.FieldType {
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

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedFields: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields.FieldType?
        public var readOnly: Bool?

        public init(name: String? = nil, fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get.ReservedFields.FieldType? = nil, readOnly: Bool? = nil) {
            self.name = name
            self.fieldType = fieldType
            self.readOnly = readOnly
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create.FieldType {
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

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create.FieldType {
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

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update.FieldType {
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

extension TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case date
        case other(String)
    }
}
