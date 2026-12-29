import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            var schedules: TwilioSendGridContracts2.V3.Campaigns.Schedules { get }
            func list(
                _ query: TwilioSendGridContracts2.V3.Campaigns.Request.ListQuery,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Reply.List
            func create(
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Campaigns.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Campaigns2xx
            func get(campaignId: Int64, _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.GetHeaders) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Reply.Get
            func update(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts2.V3.Campaigns.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Campaigns2xx
            func delete(campaignId: Int64, _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Campaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/campaigns"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Campaigns.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/campaigns"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Campaigns.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/campaigns"
        \.campaignId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/campaigns"
        \.campaignId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Campaigns.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/campaigns"
        \.campaignId
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var subject: String?
        public var senderId: Int64?
        public var listIds: [Int64]?
        public var segmentIds: [Int64]?
        public var categories: [String]?
        public var suppressionGroupId: Int64?
        public var customUnsubscribeUrl: String?
        public var ipPool: String?
        public var htmlContent: String?
        public var plainContent: String?
        public var editor: TwilioSendGridContracts2.V3.Campaigns.Request.Create.Editor?

        public init(
            title: String,
            subject: String? = nil,
            senderId: Int64? = nil,
            listIds: [Int64]? = nil,
            segmentIds: [Int64]? = nil,
            categories: [String]? = nil,
            suppressionGroupId: Int64? = nil,
            customUnsubscribeUrl: String? = nil,
            ipPool: String? = nil,
            htmlContent: String? = nil,
            plainContent: String? = nil,
            editor: TwilioSendGridContracts2.V3.Campaigns.Request.Create.Editor? = nil
        ) {
            self.title = title
            self.subject = subject
            self.senderId = senderId
            self.listIds = listIds
            self.segmentIds = segmentIds
            self.categories = categories
            self.suppressionGroupId = suppressionGroupId
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.ipPool = ipPool
            self.htmlContent = htmlContent
            self.plainContent = plainContent
            self.editor = editor
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var subject: String
        public var categories: [String]
        public var htmlContent: String
        public var plainContent: String

        public init(title: String, subject: String, categories: [String], htmlContent: String, plainContent: String) {
            self.title = title
            self.subject = subject
            self.categories = categories
            self.htmlContent = htmlContent
            self.plainContent = plainContent
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.Campaigns2xx]?

        public init(result: [Twilio.SendGrid.Campaigns2xx]? = nil) {
            self.result = result
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var categories: [String]?
        public var customUnsubscribeUrl: String?
        public var htmlContent: String?
        public var id: Int64?
        public var ipPool: String?
        public var listIds: [Int64]?
        public var plainContent: String?
        public var segmentIds: [Int64]?
        public var senderId: Int64?
        public var status: String?
        public var subject: String?
        public var suppressionGroupId: Int64?
        public var title: String?

        public init(
            categories: [String]? = nil,
            customUnsubscribeUrl: String? = nil,
            htmlContent: String? = nil,
            id: Int64? = nil,
            ipPool: String? = nil,
            listIds: [Int64]? = nil,
            plainContent: String? = nil,
            segmentIds: [Int64]? = nil,
            senderId: Int64? = nil,
            status: String? = nil,
            subject: String? = nil,
            suppressionGroupId: Int64? = nil,
            title: String? = nil
        ) {
            self.categories = categories
            self.customUnsubscribeUrl = customUnsubscribeUrl
            self.htmlContent = htmlContent
            self.id = id
            self.ipPool = ipPool
            self.listIds = listIds
            self.plainContent = plainContent
            self.segmentIds = segmentIds
            self.senderId = senderId
            self.status = status
            self.subject = subject
            self.suppressionGroupId = suppressionGroupId
            self.title = title
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.Create.Editor {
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

extension TwilioSendGridContracts2.V3.Campaigns.Request.Create {
    public enum Editor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case code
        case design
        case other(String)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
