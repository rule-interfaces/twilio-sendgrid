import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var contacts: TwilioSendGridContracts2.V3.Marketing.Lists.Contacts { get }
            func list(_ query: TwilioSendGridContracts2.V3.Marketing.Lists.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Reply.List
            func create(_ request: TwilioSendGridContracts2.V3.Marketing.Lists.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.List
            func get(id: String, _ query: TwilioSendGridContracts2.V3.Marketing.Lists.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Reply.Get
            func update(id: String, _ request: TwilioSendGridContracts2.V3.Marketing.Lists.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.List
            func delete(
                id: String,
                _ query: TwilioSendGridContracts2.V3.Marketing.Lists.Request.DeleteQuery
            ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply>
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists: HTTP.Interface {}

extension TwilioSendGridContracts2.V3.Marketing.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/lists"
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Lists.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/marketing/lists"
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Lists.Request.Create.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/marketing/lists"
        \.id
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Lists.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/marketing/lists"
        \.id
        HTTP.Body.json(TwilioSendGridContracts2.V3.Marketing.Lists.Request.Update.self)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/marketing/lists"
        \.id
        HTTP.Query.form(TwilioSendGridContracts2.V3.Marketing.Lists.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply>>, Twilio.SendGrid.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply.coder), or: Twilio.SendGrid.Failure.refusal)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists {
    public enum Request {}
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Double?
        public var pageToken: String?

        public init(pageSize: Double? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var contactSample: Bool?

        public init(contactSample: Bool? = nil) {
            self.contactSample = contactSample
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var deleteContacts: Bool?

        public init(deleteContacts: Bool? = nil) {
            self.deleteContacts = deleteContacts
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists {
    public enum Reply {}
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Twilio.SendGrid.List]?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.Metadata?

        public init(result: [Twilio.SendGrid.List]? = nil, metadata: Twilio.SendGrid.Metadata? = nil) {
            self.result = result
            self.metadata = metadata
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var contactCount: Int64?
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.SelfMetadata?
        public var contactSample: Twilio.SendGrid.ContactDetails?

        public init(id: String? = nil, name: String? = nil, contactCount: Int64? = nil, metadata: Twilio.SendGrid.SelfMetadata? = nil, contactSample: Twilio.SendGrid.ContactDetails? = nil) {
            self.id = id
            self.name = name
            self.contactCount = contactCount
            self.metadata = metadata
            self.contactSample = contactSample
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok(TwilioSendGridContracts2.V3.Marketing.Lists.Reply.Delete)
        case noContent(String)
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(TwilioSendGridContracts2.V3.Marketing.Lists.Reply.Delete.coder).parse(&reply))
                case 204: .noContent(try HTTP.Reply.JSON(String.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(TwilioSendGridContracts2.V3.Marketing.Lists.Reply.Delete.coder).serialize(value, into: &reply)
                case (.noContent(let value), 204): try HTTP.Reply.JSON(String.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
