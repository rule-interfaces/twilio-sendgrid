public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identifiers: Identifiers.Interface, Sendable {
        public protocol Interface {
            func delete(
                id: String,
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Reply.Delete
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/contacts"
        \.id
        "identifiers"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var identifierType: TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete.IdentifierType
        public var identifierValue: String

        public init(identifierType: TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete.IdentifierType, identifierValue: String) {
            self.identifierType = identifierType
            self.identifierValue = identifierValue
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var jobId: JSON

        public init(jobId: JSON) {
            self.jobId = jobId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete.IdentifierType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL": .email
            case "PHONENUMBERID": .phonenumberid
            case "EXTERNALID": .externalid
            case "ANONYMOUSID": .anonymousid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "EMAIL"
        case .phonenumberid: "PHONENUMBERID"
        case .externalid: "EXTERNALID"
        case .anonymousid: "ANONYMOUSID"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete {
    public enum IdentifierType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case phonenumberid
        case externalid
        case anonymousid
        case other(String)
    }
}
