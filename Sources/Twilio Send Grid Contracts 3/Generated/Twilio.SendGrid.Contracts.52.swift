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

extension TwilioSendGridContracts3.V3.Asm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppressions: Suppressions.Interface, Sendable {
        public protocol Interface {
            var global: TwilioSendGridContracts3.V3.Asm.Suppressions.Global { get }
            func list(_ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Request.ListHeaders) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.List]
            func get(
                email: String,
                _ headers: TwilioSendGridContracts3.V3.Asm.Suppressions.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.Get
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/suppressions"
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Suppressions.Request.ListHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/asm/suppressions"
        \.email
        HTTP.Header.record(TwilioSendGridContracts3.V3.Asm.Suppressions.Request.GetHeaders.self)
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var groupId: Int64
        public var groupName: String
        public var createdAt: Int64

        public init(email: String, groupId: Int64, groupName: String, createdAt: Int64) {
            self.email = email
            self.groupId = groupId
            self.groupName = groupName
            self.createdAt = createdAt
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var suppressions: [TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.Get.Suppressions]

        public init(suppressions: [TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.Get.Suppressions]) {
            self.suppressions = suppressions
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request.ListHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm.Suppressions.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suppressions: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Int64
        public var isDefault: Bool
        public var name: String
        public var suppressed: Bool

        public init(description: String, id: Int64, isDefault: Bool, name: String, suppressed: Bool) {
            self.description = description
            self.id = id
            self.isDefault = isDefault
            self.name = name
            self.suppressed = suppressed
        }
    }
}
