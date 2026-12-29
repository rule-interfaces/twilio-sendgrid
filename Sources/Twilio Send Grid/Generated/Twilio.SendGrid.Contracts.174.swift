import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Certificate: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let certId: String
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public func certificate(_ certId: String) -> Twilio.SendGrid.Path.V3.Sso.Certificate { .init(contract: contract, certId: certId) }
}

extension Twilio.SendGrid.Path.V3.Sso.Certificate {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody { try await self.contract.v3.sso.certificates.get(certId: self.certId) }

    public func update(publicCertificate: String? = nil, enabled: Bool? = nil, integrationId: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody {
        try await self.contract.v3.sso.certificates.update(
            certId: self.certId,
            TwilioSendGridContracts3.V3.Sso.Certificates.Request.Update(publicCertificate: publicCertificate, enabled: enabled, integrationId: integrationId)
        )
    }

    public func delete() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody { try await self.contract.v3.sso.certificates.delete(certId: self.certId) }
}
