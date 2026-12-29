public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts1.V3.Whitelabel.Links {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subuser: Subuser.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200
            func delete(_ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.DeleteQuery) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser: HTTP.Interface {}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/whitelabel/links/subuser"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/whitelabel/links/subuser"
        HTTP.Query.form(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.DeleteQuery.self)
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser {
    public enum Request {}
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}
