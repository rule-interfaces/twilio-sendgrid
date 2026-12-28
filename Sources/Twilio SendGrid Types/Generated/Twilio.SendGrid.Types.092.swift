public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subuser: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool
        public var id: Double
        public var username: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var region: Twilio.SendGrid.Subuser.Region?

        public init(disabled: Bool, id: Double, username: String, email: Coder::Coder.Text<Email::Email.Address>, region: Twilio.SendGrid.Subuser.Region? = nil) {
            self.disabled = disabled
            self.id = id
            self.username = username
            self.email = email
            self.region = region
        }
    }
}

extension Twilio.SendGrid.Subuser.Region {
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

extension Twilio.SendGrid.Subuser {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case eu
        case other(String)
    }
}
