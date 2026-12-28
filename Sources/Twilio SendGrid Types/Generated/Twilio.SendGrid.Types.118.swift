public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionalTemplatesVersionOutputLean: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var templateId: String?
        public var active: Int64?
        public var name: String?
        public var subject: String?
        public var updatedAt: String?
        public var generatePlainContent: Bool?
        public var htmlContent: String?
        public var plainContent: String?
        public var editor: Twilio.SendGrid.TransactionalTemplatesVersionOutputLean.Editor?
        public var thumbnailUrl: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            templateId: String? = nil,
            active: Int64? = nil,
            name: String? = nil,
            subject: String? = nil,
            updatedAt: String? = nil,
            generatePlainContent: Bool? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            editor: Twilio.SendGrid.TransactionalTemplatesVersionOutputLean.Editor? = nil,
            thumbnailUrl: String? = nil
        ) {
            self.id = id
            self.templateId = templateId
            self.active = active
            self.name = name
            self.subject = subject
            self.updatedAt = updatedAt
            self.generatePlainContent = generatePlainContent
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.editor = editor
            self.thumbnailUrl = thumbnailUrl
        }
    }
}

extension Twilio.SendGrid.TransactionalTemplatesVersionOutputLean.Editor {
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

extension Twilio.SendGrid.TransactionalTemplatesVersionOutputLean {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
