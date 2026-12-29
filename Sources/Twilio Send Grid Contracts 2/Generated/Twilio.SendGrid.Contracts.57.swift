import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Contactdb.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetQuery,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Get
            func create(
                _ request: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/recipients/search"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/recipients/search"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("{field_name}")
        public var fieldName: String?

        public init(fieldName: String? = nil) {
            self.fieldName = fieldName
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var listId: Int32
        public var conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]

        public init(listId: Int32, conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]) {
            self.listId = listId
            self.conditions = conditions
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var recipients: [Twilio.SendGrid.ContactdbRecipient200]?

        public init(recipients: [Twilio.SendGrid.ContactdbRecipient200]? = nil) {
            self.recipients = recipients
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recipients: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients]?
        public var recipientCount: Int64?

        public init(recipients: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients]? = nil, recipientCount: Int64? = nil) {
            self.recipients = recipients
            self.recipientCount = recipientCount
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields.Value {
    public static var coder: Twilio.SendGrid.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case text(String)
        case other(JSON)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFields: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var name: String?
        public var value: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields.Value?
        public var type: String?

        public init(id: Int64? = nil, name: String? = nil, value: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields.Value? = nil, type: String? = nil) {
            self.id = id
            self.name = name
            self.value = value
            self.type = type
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recipients: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64?
        public var email: String?
        public var id: String?
        public var lastEmailed: Int64?
        public var lastClicked: Int64?
        public var lastOpened: Int64?
        public var customFields: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields]?
        public var updatedAt: Int64?
        public var firstName: String?

        public init(
            createdAt: Int64? = nil,
            email: String? = nil,
            id: String? = nil,
            lastEmailed: Int64? = nil,
            lastClicked: Int64? = nil,
            lastOpened: Int64? = nil,
            customFields: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create.Recipients.CustomFields]? = nil,
            updatedAt: Int64? = nil,
            firstName: String? = nil
        ) {
            self.createdAt = createdAt
            self.email = email
            self.id = id
            self.lastEmailed = lastEmailed
            self.lastClicked = lastClicked
            self.lastOpened = lastOpened
            self.customFields = customFields
            self.updatedAt = updatedAt
            self.firstName = firstName
        }
    }
}
