public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Validations.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GetValidationsEmailJobs200Response
            func create(_ request: TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PutValidationsEmailJobs200Response
            func get(jobId: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GetValidationsEmailJobsJobId200Response
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/validations/email/jobs"
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/validations/email/jobs"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/validations/email/jobs"
        \.jobId
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileType: TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create.FileType

        public init(fileType: TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create.FileType) {
            self.fileType = fileType
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "csv": .csv
            case "zip": .zip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csv: "csv"
        case .zip: "zip"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts1.V3.Validations.Email.Jobs.Request.Create {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case zip
        case other(String)
    }
}
