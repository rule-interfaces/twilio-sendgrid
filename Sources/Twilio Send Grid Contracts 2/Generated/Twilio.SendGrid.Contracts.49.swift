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

extension TwilioSendGridContracts2.V3.Campaigns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            var now: TwilioSendGridContracts2.V3.Campaigns.Schedules.Now { get }
            var test: TwilioSendGridContracts2.V3.Campaigns.Schedules.Test { get }
            func get(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Get
            func create(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders,
                _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Create
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create
            func update(
                campaignId: Int64,
                _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders,
                _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Update
            func delete(campaignId: Int64, _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/campaigns"
        \.campaignId
        "schedules"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/campaigns"
        \.campaignId
        "schedules"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/campaigns"
        \.campaignId
        "schedules"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders.self)
        HTTP.Body.json(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/campaigns"
        \.campaignId
        "schedules"
        HTTP.Header.record(TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders.self)
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sendAt: Int64

        public init(sendAt: Int64) {
            self.sendAt = sendAt
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var sendAt: Int64

        public init(sendAt: Int64) {
            self.sendAt = sendAt
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var sendAt: Int64

        public init(sendAt: Int64) {
            self.sendAt = sendAt
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var sendAt: Int64
        public let status: TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create.Status

        public init(id: Int64, sendAt: Int64) {
            self.id = id
            self.sendAt = sendAt
            self.status = .scheduled
        }

        private init(id: Int64, sendAt: Int64, status: TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create.Status) {
            self.id = id
            self.sendAt = sendAt
            self.status = status
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var sendAt: Int64
        public var status: String

        public init(id: Int64, sendAt: Int64, status: String) {
            self.id = id
            self.sendAt = sendAt
            self.status = status
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create.Status {
    public var description: String { rawValue }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scheduled = "Scheduled"
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}
