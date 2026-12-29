public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinglesendResponseShort: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: Twilio.SendGrid.SinglesendResponseShort.Status
        public var categories: [String]
        public var isAbtest: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var abtest: Twilio.SendGrid.AbTestSummary?
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            status: Twilio.SendGrid.SinglesendResponseShort.Status,
            categories: [String],
            isAbtest: Bool,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            abtest: Twilio.SendGrid.AbTestSummary? = nil,
            sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.categories = categories
            self.isAbtest = isAbtest
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.abtest = abtest
            self.sendAt = sendAt
        }
    }
}

extension Twilio.SendGrid.SinglesendResponseShort.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "scheduled": .scheduled
            case "triggered": .triggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .scheduled: "scheduled"
        case .triggered: "triggered"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SinglesendResponseShort {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case triggered
        case other(String)
    }
}
