public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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

extension TwilioSendGridContracts3.V3.Designs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PreBuilts: PreBuilts.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Designs.PreBuilts.Reply.List
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
            func duplicate(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/designs/pre-builts"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/designs/pre-builts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/designs/pre-builts"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate.self)
    }
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Request {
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

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var editor: TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate.Editor?

        public init(name: String? = nil, editor: TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate.Editor? = nil) {
            self.name = name
            self.editor = editor
        }
    }
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Reply {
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

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate.Editor {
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

extension TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
