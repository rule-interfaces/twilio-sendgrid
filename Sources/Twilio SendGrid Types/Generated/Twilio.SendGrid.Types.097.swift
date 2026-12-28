public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionalTemplateVersionOutput: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subject: String
        public var warnings: [Twilio.SendGrid.TransactionalTemplateWarning]?
        public var active: Int64?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var editor: Twilio.SendGrid.TransactionalTemplateVersionOutput.Editor?
        public var testData: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var templateId: String?
        public var updatedAt: String?
        public var thumbnailUrl: String?

        public init(
            name: String,
            subject: String,
            warnings: [Twilio.SendGrid.TransactionalTemplateWarning]? = nil,
            active: Int64? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            editor: Twilio.SendGrid.TransactionalTemplateVersionOutput.Editor? = nil,
            testData: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            templateId: String? = nil,
            updatedAt: String? = nil,
            thumbnailUrl: String? = nil
        ) {
            self.name = name
            self.subject = subject
            self.warnings = warnings
            self.active = active
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.editor = editor
            self.testData = testData
            self.id = id
            self.templateId = templateId
            self.updatedAt = updatedAt
            self.thumbnailUrl = thumbnailUrl
        }
    }
}

extension Twilio.SendGrid.TransactionalTemplateVersionOutput.Editor {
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

extension Twilio.SendGrid.TransactionalTemplateVersionOutput {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
