public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignOutput: Hashable, Sendable, JSON.Coded {
        public var htmlContent: String
        public var name: String?
        public var editor: Twilio.SendGrid.DesignOutput.Editor?
        public var plainContent: String?

        public init(htmlContent: String, name: String? = nil, editor: Twilio.SendGrid.DesignOutput.Editor? = nil, plainContent: String? = nil) {
            self.htmlContent = htmlContent
            self.name = name
            self.editor = editor
            self.plainContent = plainContent
        }
    }
}

extension Twilio.SendGrid.DesignOutput.Editor {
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

extension Twilio.SendGrid.DesignOutput {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
