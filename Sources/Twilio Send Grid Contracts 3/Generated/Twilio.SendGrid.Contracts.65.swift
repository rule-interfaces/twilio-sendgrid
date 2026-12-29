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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioSendGridContracts3.V3.Templates.Versions { get }
            func list(
                _ query: TwilioSendGridContracts3.V3.Templates.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Templates.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Templates.Reply.List
            func create(
                _ headers: TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Templates.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate
            func get(templateId: String, _ headers: TwilioSendGridContracts3.V3.Templates.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate
            func duplicate(
                templateId: String,
                _ headers: TwilioSendGridContracts3.V3.Templates.Request.DuplicateHeaders,
                _ request: TwilioSendGridContracts3.V3.Templates.Request.Duplicate
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate
            func update(
                templateId: String,
                _ headers: TwilioSendGridContracts3.V3.Templates.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.Templates.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate
            func delete(templateId: String, _ headers: TwilioSendGridContracts3.V3.Templates.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/templates"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Templates.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/templates"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Templates.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/templates"
        \.templateId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/templates"
        \.templateId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.DuplicateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Templates.Request.Duplicate.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/templates"
        \.templateId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Templates.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/templates"
        \.templateId
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Double
        public var generations: TwilioSendGridContracts3.V3.Templates.Request.ListQuery.Generations?
        public var pageToken: String?

        public init(pageSize: Double, generations: TwilioSendGridContracts3.V3.Templates.Request.ListQuery.Generations? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.generations = generations
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var generation: TwilioSendGridContracts3.V3.Templates.Request.Create.Generation?

        public init(name: String, generation: TwilioSendGridContracts3.V3.Templates.Request.Create.Generation? = nil) {
            self.name = name
            self.generation = generation
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct DuplicateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Templates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.TransactionalTemplatesTemplateLean]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.TemplatesMetadata?

        public init(result: [Twilio.SendGrid.TransactionalTemplatesTemplateLean]? = nil, metadata: Twilio.SendGrid.TemplatesMetadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.ListQuery.Generations {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts3.V3.Templates.Request.ListQuery {
    public enum Generations: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case legacy
        case dynamic
        case legacyDynamic = "legacy,dynamic"
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.Create.Generation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "legacy": .legacy
            case "dynamic": .dynamic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legacy: "legacy"
        case .dynamic: "dynamic"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.Create {
    public enum Generation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case dynamic
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.DuplicateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.DuplicateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
