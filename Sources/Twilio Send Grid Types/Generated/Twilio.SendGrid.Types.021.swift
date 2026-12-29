public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledSendStatus: Hashable, Sendable, JSON.Coded {
        public var batchId: String
        public var status: Twilio.SendGrid.ScheduledSendStatus.Status

        public init(batchId: String, status: Twilio.SendGrid.ScheduledSendStatus.Status) {
            self.batchId = batchId
            self.status = status
        }
    }
}

extension Twilio.SendGrid.ScheduledSendStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.ScheduledSendStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case pause
        case other(String)
    }
}
