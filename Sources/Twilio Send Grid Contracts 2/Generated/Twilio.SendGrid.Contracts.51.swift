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

extension TwilioSendGridContracts2.V3.Contactdb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFields: CustomFields.Interface, Sendable {
        public protocol Interface {
            func list(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.CustomFields.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbCustomFieldId2xx
            func get(
                customFieldId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbCustomFieldId2xx
            func delete(
                customFieldId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LmcContactdbErrorResponse
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/custom_fields"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/contactdb/custom_fields"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/contactdb/custom_fields"
        \.customFieldId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/contactdb/custom_fields"
        \.customFieldId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?

        public init(name: String? = nil, type: String? = nil) {
            self.name = name
            self.type = type
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var customFields: [Twilio.SendGrid.ContactdbCustomFieldId2xx]

        public init(customFields: [Twilio.SendGrid.ContactdbCustomFieldId2xx]) {
            self.customFields = customFields
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
