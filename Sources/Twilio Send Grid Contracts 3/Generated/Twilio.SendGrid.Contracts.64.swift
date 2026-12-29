public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func create(
                templateId: String,
                _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders,
                _ request: TwilioSendGridContracts3.V3.Templates.Versions.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput
            func get(
                templateId: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput
            func update(
                templateId: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts3.V3.Templates.Versions.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput
            func delete(
                templateId: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.DeleteHeaders
            ) async throws(Twilio.SendGrid.Failure)
            func activate(
                templateId: String,
                versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ headers: TwilioSendGridContracts3.V3.Templates.Versions.Request.ActivateHeaders
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Templates.Versions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/templates"
        \.templateId
        "versions"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Templates.Versions.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/templates"
        \.templateId
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Versions.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/templates"
        \.templateId
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Versions.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Templates.Versions.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/templates"
        \.templateId
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Versions.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/templates"
        \.templateId
        "versions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "activate"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Templates.Versions.Request.ActivateHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subject: String
        public var active: Int64?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Create.Editor?
        public var testData: String?

        public init(
            name: String,
            subject: String,
            active: Int64? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Create.Editor? = nil,
            testData: String? = nil
        ) {
            self.name = name
            self.subject = subject
            self.active = active
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.editor = editor
            self.testData = testData
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subject: String
        public var active: Int64?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Update.Editor?
        public var testData: String?

        public init(
            name: String,
            subject: String,
            active: Int64? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Update.Editor? = nil,
            testData: String? = nil
        ) {
            self.name = name
            self.subject = subject
            self.active = active
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.editor = editor
            self.testData = testData
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request {
    public struct ActivateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.Create.Editor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "design": .design
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .design: "design"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.Create {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.Update.Editor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "design": .design
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .design: "design"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.Update {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.ActivateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Templates.Versions.Request.ActivateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
