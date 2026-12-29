public import Coder
public import Domain
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Domain
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Validations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var jobs: TwilioSendGridContracts1.V3.Validations.Email.Jobs { get }
            func create(_ request: TwilioSendGridContracts1.V3.Validations.Email.Request.Create) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Validations.Email.Reply.Create
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Validations.Email.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/validations/email"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Validations.Email.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Validations.Email.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var source: String?

        public init(email: String, source: String? = nil) {
            self.email = email
            self.source = source
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email {
    public enum Reply {}
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result

        public init(result: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Valid": .valid
            case "Risky": .risky
            case "Invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "Valid"
        case .risky: "Risky"
        case .invalid: "Invalid"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public var hasValidAddressSyntax: Bool
        public var hasMxOrARecord: Bool
        public var isSuspectedDisposableAddress: Bool

        public init(hasValidAddressSyntax: Bool, hasMxOrARecord: Bool, isSuspectedDisposableAddress: Bool) {
            self.hasValidAddressSyntax = hasValidAddressSyntax
            self.hasMxOrARecord = hasMxOrARecord
            self.isSuspectedDisposableAddress = isSuspectedDisposableAddress
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalPart: Hashable, Sendable, JSON.Coded {
        public var isSuspectedRoleAddress: Bool

        public init(isSuspectedRoleAddress: Bool) {
            self.isSuspectedRoleAddress = isSuspectedRoleAddress
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Additional: Hashable, Sendable, JSON.Coded {
        public var hasKnownBounces: Bool
        public var hasSuspectedBounces: Bool

        public init(hasKnownBounces: Bool, hasSuspectedBounces: Bool) {
            self.hasKnownBounces = hasKnownBounces
            self.hasSuspectedBounces = hasSuspectedBounces
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case risky
        case invalid
        case other(String)
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Checks: Hashable, Sendable, JSON.Coded {
        public var domain: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.Domain
        public var localPart: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.LocalPart
        public var additional: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.Additional

        public init(
            domain: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.Domain,
            localPart: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.LocalPart,
            additional: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks.Additional
        ) {
            self.domain = domain
            self.localPart = localPart
            self.additional = additional
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var verdict: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Verdict
        public var score: Double
        public var local: String
        public var host: Coder::Coder.Text<Domain::Domain>
        public var checks: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks
        public var ipAddress: String
        public var suggestion: String?
        public var source: String?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            verdict: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Verdict,
            score: Double,
            local: String,
            host: Coder::Coder.Text<Domain::Domain>,
            checks: TwilioSendGridContracts1.V3.Validations.Email.Reply.Create.Result.Checks,
            ipAddress: String,
            suggestion: String? = nil,
            source: String? = nil
        ) {
            self.email = email
            self.verdict = verdict
            self.score = score
            self.local = local
            self.host = host
            self.checks = checks
            self.ipAddress = ipAddress
            self.suggestion = suggestion
            self.source = source
        }
    }
}
