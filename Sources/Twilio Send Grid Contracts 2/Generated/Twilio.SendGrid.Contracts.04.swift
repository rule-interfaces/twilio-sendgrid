public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List
            func create(
                _ request: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.Create
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactExport
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/contacts/exports"
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/contacts/exports"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/contacts/exports"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var segmentIds: [String]?
        public var notifications: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.Notifications?
        public var fileType: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.FileType?
        public var maxFileSize: Int64?

        public init(
            listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            segmentIds: [String]? = nil,
            notifications: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.Notifications? = nil,
            fileType: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.FileType? = nil,
            maxFileSize: Int64? = nil
        ) {
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.notifications = notifications
            self.fileType = fileType
            self.maxFileSize = maxFileSize
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Metadata?

        public init(
            result: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result]? = nil,
            metadata: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Metadata? = nil
        ) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.Metadata
        public var id: String?

        public init(metadata: Twilio.SendGrid.Metadata, id: String? = nil) {
            self.metadata = metadata
            self.id = id
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segments: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Name")
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lists: Hashable, Sendable, JSON.Coded {
        @Named("ID")
        public var id: String?
        @Named("Name")
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var prev: String?
        public var `self`: String?
        public var next: String?

        public init(prev: String? = nil, self _self: String? = nil, next: String? = nil) {
            self.prev = prev
            self.`self` = _self
            self.next = next
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        public var createdAt: String?
        public var completedAt: String?
        public var expiresAt: String?
        public var urls: [String]?
        public var userId: String?
        public var exportType: String?
        public var segments: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Segments]?
        public var lists: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Lists]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Metadata?

        public init(
            id: String? = nil,
            status: String? = nil,
            createdAt: String? = nil,
            completedAt: String? = nil,
            expiresAt: String? = nil,
            urls: [String]? = nil,
            userId: String? = nil,
            exportType: String? = nil,
            segments: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Segments]? = nil,
            lists: [TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Lists]? = nil,
            metadata: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List.Result.Metadata? = nil
        ) {
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.completedAt = completedAt
            self.expiresAt = expiresAt
            self.urls = urls
            self.userId = userId
            self.exportType = exportType
            self.segments = segments
            self.lists = lists
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var prev: String?
        public var `self`: String?
        public var next: String?

        public init(prev: String? = nil, self _self: String? = nil, next: String? = nil) {
            self.prev = prev
            self.`self` = _self
            self.next = next
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.FileType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "csv": .csv
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csv: "csv"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        public var email: Bool?

        public init(email: Bool? = nil) {
            self.email = email
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create {
    public enum FileType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case json
        case other(String)
    }
}
