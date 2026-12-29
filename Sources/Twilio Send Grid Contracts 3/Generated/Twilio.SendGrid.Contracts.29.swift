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

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Categories: Categories.Interface, Sendable {
        public protocol Interface {
            var stats: TwilioSendGridContracts3.V3.Categories.Stats { get }
            func list(
                _ query: TwilioSendGridContracts3.V3.Categories.Request.ListQuery,
                _ headers: TwilioSendGridContracts3.V3.Categories.Request.ListHeaders
            ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Categories.Reply.List]
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Categories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/categories"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Categories.Request.ListQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Categories.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Categories {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Categories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var category: String?
        public var offset: Int64?

        public init(limit: Int64? = nil, category: String? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.category = category
            self.offset = offset
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Categories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var category: String

        public init(category: String) {
            self.category = category
        }
    }
}

extension TwilioSendGridContracts3.V3.Categories.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Categories.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
