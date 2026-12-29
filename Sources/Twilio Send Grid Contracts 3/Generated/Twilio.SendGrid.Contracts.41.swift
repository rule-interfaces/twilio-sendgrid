public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credits: Credits.Interface, Sendable {
        public protocol Interface {
            var remaining: TwilioSendGridContracts3.V3.Subusers.Credits.Remaining { get }
            func get(subuserName: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits
            func replace(subuserName: String, _ request: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/subusers"
        \.subuserName
        "credits"
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/subusers"
        \.subuserName
        "credits"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.self)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.TypeValue
        public var resetFrequency: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.ResetFrequency?
        public var total: Int64?

        public init(
            type: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.TypeValue,
            resetFrequency: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.ResetFrequency? = nil,
            total: Int64? = nil
        ) {
            self.type = type
            self.resetFrequency = resetFrequency
            self.total = total
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unlimited": .unlimited
            case "recurring": .recurring
            case "nonrecurring": .nonrecurring
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlimited: "unlimited"
        case .recurring: "recurring"
        case .nonrecurring: "nonrecurring"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.ResetFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "weekly": .weekly
            case "daily": .daily
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .weekly: "weekly"
        case .daily: "daily"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlimited
        case recurring
        case nonrecurring
        case other(String)
    }
}

extension TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace {
    public enum ResetFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case weekly
        case daily
        case other(String)
    }
}
