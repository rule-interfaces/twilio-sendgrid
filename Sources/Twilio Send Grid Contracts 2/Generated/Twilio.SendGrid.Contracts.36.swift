import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.SendIps.Ips {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subusers: Subusers.Interface, Sendable {
        public protocol Interface {
            func list(
                ip: String,
                _ query: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Request.ListQuery
            ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/send_ips/ips"
        \.ip
        "subusers"
        HTTP.Query.form(TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var afterKey: Int64?
        public var limit: Int64?

        public init(afterKey: Int64? = nil, limit: Int64? = nil) {
            self.afterKey = afterKey
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [String]?
        @Named("_metadata")
        public var metadata: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List.Metadata?

        public init(result: [String]? = nil, metadata: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List.Metadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextParams: Hashable, Sendable, JSON.Coded {
        public var afterKey: String?
        public var limit: String?

        public init(afterKey: String? = nil, limit: String? = nil) {
            self.afterKey = afterKey
            self.limit = limit
        }
    }
}

extension TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextParams: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List.Metadata.NextParams?

        public init(nextParams: TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List.Metadata.NextParams? = nil) {
            self.nextParams = nextParams
        }
    }
}
