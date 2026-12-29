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

extension TwilioSendGridContracts3.V3.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var certificates: TwilioSendGridContracts3.V3.Sso.Integrations.Certificates { get }
            func list(_ query: TwilioSendGridContracts3.V3.Sso.Integrations.Request.ListQuery) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SsoIntegration]
            func create(_ request: TwilioSendGridContracts3.V3.Sso.Integrations.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration
            func get(id: String, _ query: TwilioSendGridContracts3.V3.Sso.Integrations.Request.GetQuery) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration
            func update(
                id: String,
                _ query: TwilioSendGridContracts3.V3.Sso.Integrations.Request.UpdateQuery,
                _ request: TwilioSendGridContracts3.V3.Sso.Integrations.Request.Update
            ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration
            func delete(id: String) async throws(Twilio.SendGrid.Failure)
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Sso.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/sso/integrations"
        HTTP.Query.form(TwilioSendGridContracts3.V3.Sso.Integrations.Request.ListQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sso/integrations"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Integrations.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/sso/integrations"
        \.id
        HTTP.Query.form(TwilioSendGridContracts3.V3.Sso.Integrations.Request.GetQuery.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/sso/integrations"
        \.id
        HTTP.Query.form(TwilioSendGridContracts3.V3.Sso.Integrations.Request.UpdateQuery.self)
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Integrations.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/sso/integrations"
        \.id
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var si: Bool?

        public init(si: Bool? = nil) {
            self.si = si
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool
        public var signinUrl: String
        public var signoutUrl: String
        public var entityId: String
        public var completedIntegration: Bool?

        public init(name: String, enabled: Bool, signinUrl: String, signoutUrl: String, entityId: String, completedIntegration: Bool? = nil) {
            self.name = name
            self.enabled = enabled
            self.signinUrl = signinUrl
            self.signoutUrl = signoutUrl
            self.entityId = entityId
            self.completedIntegration = completedIntegration
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var si: Bool?

        public init(si: Bool? = nil) {
            self.si = si
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var si: Bool?

        public init(si: Bool? = nil) {
            self.si = si
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool
        public var signinUrl: String
        public var signoutUrl: String
        public var entityId: String
        public var completedIntegration: Bool?

        public init(name: String, enabled: Bool, signinUrl: String, signoutUrl: String, entityId: String, completedIntegration: Bool? = nil) {
            self.name = name
            self.enabled = enabled
            self.signinUrl = signinUrl
            self.signoutUrl = signoutUrl
            self.entityId = entityId
            self.completedIntegration = completedIntegration
        }
    }
}
