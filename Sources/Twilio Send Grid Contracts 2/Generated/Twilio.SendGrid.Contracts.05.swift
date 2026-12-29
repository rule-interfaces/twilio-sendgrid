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
    public struct Imports: Imports.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply.Create
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactImport
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/marketing/contacts/imports"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/contacts/imports"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let fileType: TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create.FileType
        public var fieldMappings: [String?]
        public var listIds: [String]?

        public init(fieldMappings: [String?], listIds: [String]? = nil) {
            self.fieldMappings = fieldMappings
            self.listIds = listIds
            self.fileType = .csv
        }

        private init(fileType: TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create.FileType, fieldMappings: [String?], listIds: [String]?) {
            self.fileType = fileType
            self.fieldMappings = fieldMappings
            self.listIds = listIds
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var jobId: String?
        public var uploadUri: String?
        public var uploadHeaders: [TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply.Create.UploadHeaders]?

        public init(jobId: String? = nil, uploadUri: String? = nil, uploadHeaders: [TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply.Create.UploadHeaders]? = nil) {
            self.jobId = jobId
            self.uploadUri = uploadUri
            self.uploadHeaders = uploadHeaders
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create.FileType {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create {
    public enum FileType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case csv
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadHeaders: Hashable, Sendable, JSON.Coded {
        public var header: String
        public var value: String

        public init(header: String, value: String) {
            self.header = header
            self.value = value
        }
    }
}
