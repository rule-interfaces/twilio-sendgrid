public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Singlesends: Singlesends.Interface, Sendable {
        public protocol Interface {
            var schedule: TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule { get }
            var categories: TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories { get }
            var search: TwilioSendGridContracts2.V3.Marketing.Singlesends.Search { get }
            func list(
                _ query: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Reply.List
            func create(_ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse
            func delete(_ query: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.DeleteQuery) async throws(Twilio.SendGrid.Failure)
            func get(id: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse
            func duplicate(id: String, _ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Duplicate) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse
            func update(id: String, _ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse
            func delete(id: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/singlesends"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/singlesends"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/singlesends"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.DeleteQuery.self).minimum(1, "ids") { $0.ids?.elements.count }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v3/marketing/singlesends/categories")
        "v3/marketing/singlesends"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v3/marketing/singlesends/search")
        "v3/marketing/singlesends"
        \.id
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Duplicate.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/singlesends"
        \.id
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/singlesends"
        \.id
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var categories: [String]?
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.SendTo?
        public var emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig?

        public init(
            name: String,
            categories: [String]? = nil,
            sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.SendTo? = nil,
            emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig? = nil
        ) {
            self.name = name
            self.categories = categories
            self.sendAt = sendAt
            self.sendTo = sendTo
            self.emailConfig = emailConfig
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var ids: Twilio.SendGrid.Joined<String>?

        public init(ids: Twilio.SendGrid.Joined<String>? = nil) {
            self.ids = ids
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var categories: [String]?
        public var sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.SendTo?
        public var emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig?

        public init(
            name: String,
            categories: [String]? = nil,
            sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.SendTo? = nil,
            emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig? = nil
        ) {
            self.name = name
            self.categories = categories
            self.sendAt = sendAt
            self.sendTo = sendTo
            self.emailConfig = emailConfig
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.SinglesendResponseShort]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McSinglesendsMetadata?

        public init(result: [Twilio.SendGrid.SinglesendResponseShort]? = nil, metadata: Twilio.SendGrid.McSinglesendsMetadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig.Editor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "design": .design
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .design: "design"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTo: Hashable, Sendable, JSON.Coded {
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var all: Bool?

        public init(listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, all: Bool? = nil) {
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.all = all
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailConfig: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var designId: String?
        public var editor: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig.Editor?
        public var suppressionGroupId: Int64?
        public var customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var senderId: Int64?
        public var ipPool: String?

        public init(
            subject: String? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            designId: String? = nil,
            editor: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig.Editor? = nil,
            suppressionGroupId: Int64? = nil,
            customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            senderId: Int64? = nil,
            ipPool: String? = nil
        ) {
            self.subject = subject
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.designId = designId
            self.editor = editor
            self.suppressionGroupId = suppressionGroupId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.senderId = senderId
            self.ipPool = ipPool
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig.Editor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "code": .code
            case "design": .design
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .code: "code"
        case .design: "design"
        case .other(let value): value
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendTo: Hashable, Sendable, JSON.Coded {
        public var listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var all: Bool?

        public init(listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, segmentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, all: Bool? = nil) {
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.all = all
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailConfig: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var generatePlainContent: Bool?
        public var designId: String?
        public var editor: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig.Editor?
        public var suppressionGroupId: Int64?
        public var customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var senderId: Int64?
        public var ipPool: String?

        public init(
            subject: String? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            generatePlainContent: Bool? = nil,
            designId: String? = nil,
            editor: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig.Editor? = nil,
            suppressionGroupId: Int64? = nil,
            customUnsubscribeUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            senderId: Int64? = nil,
            ipPool: String? = nil
        ) {
            self.subject = subject
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.generatePlainContent = generatePlainContent
            self.designId = designId
            self.editor = editor
            self.suppressionGroupId = suppressionGroupId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.senderId = senderId
            self.ipPool = ipPool
        }
    }
}
