public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionalTemplatesTemplateLean: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var generation: Twilio.SendGrid.TransactionalTemplatesTemplateLean.Generation
        public var updatedAt: String
        public var versions: [Twilio.SendGrid.TransactionalTemplatesVersionOutputLean]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            generation: Twilio.SendGrid.TransactionalTemplatesTemplateLean.Generation,
            updatedAt: String,
            versions: [Twilio.SendGrid.TransactionalTemplatesVersionOutputLean]? = nil
        ) {
            self.id = id
            self.name = name
            self.generation = generation
            self.updatedAt = updatedAt
            self.versions = versions
        }
    }
}

extension Twilio.SendGrid.TransactionalTemplatesTemplateLean.Generation {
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

extension Twilio.SendGrid.TransactionalTemplatesTemplateLean {
    public enum Generation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case dynamic
        case other(String)
    }
}
