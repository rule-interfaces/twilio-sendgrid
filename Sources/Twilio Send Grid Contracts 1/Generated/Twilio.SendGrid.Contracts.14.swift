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

extension TwilioSendGridContracts1.V3.Whitelabel.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subuser: Subuser.Interface, Sendable {
        public protocol Interface {
            var all: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All { get }
            func get(_ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf
            func delete(_ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteQuery) async throws(Twilio.SendGrid.Failure)
            func create(id: String, _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf
            func delete(id: String, _ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteIdQuery) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/domains/subuser"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/whitelabel/domains/subuser"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/whitelabel/domains"
        \.id
        "subuser"
        HTTP.Body.json(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.Create.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/whitelabel/domains"
        \.id
        "subuser"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteIdQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var username: String?

        public init(username: String? = nil) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIdQuery: Hashable, Sendable, Form.Coded {
        public var username: String?

        public init(username: String? = nil) {
            self.username = username
        }
    }
}
