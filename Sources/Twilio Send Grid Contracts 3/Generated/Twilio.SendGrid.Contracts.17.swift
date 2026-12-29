public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scores: Scores.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery,
                _ headers: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders
            ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply>
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/engagementquality/subusers/scores"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery.self)
        HTTP.Header.record(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply>>, Twilio.SendGrid.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply.coder), or: Twilio.SendGrid.Failure.refusal)
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var limit: Int64?
        public var afterKey: Int64?

        public init(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, limit: Int64? = nil, afterKey: Int64? = nil) {
            self.date = date
            self.limit = limit
            self.afterKey = afterKey
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores {
    public enum Reply {}
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.SeqScore]
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SeqMetadata?

        public init(result: [Twilio.SendGrid.SeqScore], metadata: Twilio.SendGrid.SeqMetadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.Get)
        case accepted
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders {
    public static var names: [String] { ["on-behalf-of"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(onBehalfOf: values.onBehalfOf)
    }

    public var values: Values { .init(onBehalfOf: onBehalfOf) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("on-behalf-of")
        public var onBehalfOf: String?

        public init(onBehalfOf: String? = nil) {
            self.onBehalfOf = onBehalfOf
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.Get.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.Get.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
