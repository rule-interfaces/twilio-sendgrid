public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Designs: Designs.Interface, Sendable {
        public protocol Interface {
            var preBuilts: TwilioSendGridContracts3.V3.Designs.PreBuilts { get }
            func list(_ query: TwilioSendGridContracts3.V3.Designs.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Designs.Reply.List
            func create(_ request: TwilioSendGridContracts3.V3.Designs.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
            func duplicate(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: TwilioSendGridContracts3.V3.Designs.Request.Duplicate
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: TwilioSendGridContracts3.V3.Designs.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Designs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/designs"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Designs.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/designs"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Designs.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/designs/pre-builts")
        "v3/designs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/designs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Designs.Request.Duplicate.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/designs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Designs.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/designs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Designs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?
        public var summary: Bool?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, summary: Bool? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.summary = summary
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var htmlContent: String
        public var name: String?
        public var editor: TwilioSendGridContracts3.V3.Designs.Request.Create.Editor?
        public var plainContent: String?

        public init(htmlContent: String, name: String? = nil, editor: TwilioSendGridContracts3.V3.Designs.Request.Create.Editor? = nil, plainContent: String? = nil) {
            self.htmlContent = htmlContent
            self.name = name
            self.editor = editor
            self.plainContent = plainContent
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var editor: TwilioSendGridContracts3.V3.Designs.Request.Duplicate.Editor?

        public init(name: String? = nil, editor: TwilioSendGridContracts3.V3.Designs.Request.Duplicate.Editor? = nil) {
            self.name = name
            self.editor = editor
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var subject: String?
        public var categories: [String]?

        public init(name: String? = nil, htmlContent: String? = nil, plainContent: String? = nil, generatePlainContent: Bool? = nil, subject: String? = nil, categories: [String]? = nil) {
            self.name = name
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.subject = subject
            self.categories = categories
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Designs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.DesignOutputSummary]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McDesignsMetadata?

        public init(result: [Twilio.SendGrid.DesignOutputSummary]? = nil, metadata: Twilio.SendGrid.McDesignsMetadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.Request.Create.Editor {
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

extension TwilioSendGridContracts3.V3.Designs.Request.Create {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Designs.Request.Duplicate.Editor {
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

extension TwilioSendGridContracts3.V3.Designs.Request.Duplicate {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
