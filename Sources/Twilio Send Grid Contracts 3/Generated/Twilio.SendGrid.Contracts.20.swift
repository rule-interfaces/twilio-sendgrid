public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_Send_Grid_Types

extension TwilioSendGridContracts3.V3.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioSendGridContracts3.V3.Sso.Certificates.Request.Create) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody
            func get(certId: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody
            func update(certId: String, _ request: TwilioSendGridContracts3.V3.Sso.Certificates.Request.Update) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody
            func delete(certId: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates: HTTP.Interface {}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/sso/certificates"
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Certificates.Request.Create.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/sso/certificates"
        \.certId
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/sso/certificates"
        \.certId
        HTTP.Body.json(TwilioSendGridContracts3.V3.Sso.Certificates.Request.Update.self)
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/sso/certificates"
        \.certId
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates {
    public enum Request {}
}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var publicCertificate: String
        public var integrationId: String
        public var enabled: Bool?

        public init(publicCertificate: String, integrationId: String, enabled: Bool? = nil) {
            self.publicCertificate = publicCertificate
            self.integrationId = integrationId
            self.enabled = enabled
        }
    }
}

extension TwilioSendGridContracts3.V3.Sso.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var publicCertificate: String?
        public var enabled: Bool?
        public var integrationId: String?

        public init(publicCertificate: String? = nil, enabled: Bool? = nil, integrationId: String? = nil) {
            self.publicCertificate = publicCertificate
            self.enabled = enabled
            self.integrationId = integrationId
        }
    }
}
