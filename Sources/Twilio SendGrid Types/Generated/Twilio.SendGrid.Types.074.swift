public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesignOutputSummary: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var updatedAt: String?
        public var createdAt: String?
        public var thumbnailUrl: String?
        public var name: String?
        public var editor: Twilio.SendGrid.DesignOutputSummary.Editor?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            updatedAt: String? = nil,
            createdAt: String? = nil,
            thumbnailUrl: String? = nil,
            name: String? = nil,
            editor: Twilio.SendGrid.DesignOutputSummary.Editor? = nil
        ) {
            self.id = id
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.thumbnailUrl = thumbnailUrl
            self.name = name
            self.editor = editor
        }
    }
}

extension Twilio.SendGrid.DesignOutputSummary.Editor {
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

extension Twilio.SendGrid.DesignOutputSummary {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}
