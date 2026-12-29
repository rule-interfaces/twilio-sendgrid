public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinglesendSchedule: Hashable, Sendable, JSON.Coded {
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Twilio.SendGrid.SinglesendSchedule.Status?

        public init(sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, status: Twilio.SendGrid.SinglesendSchedule.Status? = nil) {
            self.sendAt = sendAt
            self.status = status
        }
    }
}

extension Twilio.SendGrid.SinglesendSchedule.Status {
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

extension Twilio.SendGrid.SinglesendSchedule {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case triggered
        case other(String)
    }
}
