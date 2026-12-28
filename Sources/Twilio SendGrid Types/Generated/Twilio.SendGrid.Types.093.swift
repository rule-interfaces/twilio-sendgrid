public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubuserPost: Hashable, Sendable, JSON.Coded {
        public var username: String
        public var userId: Double
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var creditAllocation: Twilio.SendGrid.SubuserPost.CreditAllocation?
        public var region: Twilio.SendGrid.SubuserPost.Region?

        public init(
            username: String,
            userId: Double,
            email: Coder::Coder.Text<Email::Email.Address>,
            creditAllocation: Twilio.SendGrid.SubuserPost.CreditAllocation? = nil,
            region: Twilio.SendGrid.SubuserPost.Region? = nil
        ) {
            self.username = username
            self.userId = userId
            self.email = email
            self.creditAllocation = creditAllocation
            self.region = region
        }
    }
}

extension Twilio.SendGrid.SubuserPost.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension Twilio.SendGrid.SubuserPost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditAllocation: Hashable, Sendable, JSON.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension Twilio.SendGrid.SubuserPost {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case eu
        case other(String)
    }
}
