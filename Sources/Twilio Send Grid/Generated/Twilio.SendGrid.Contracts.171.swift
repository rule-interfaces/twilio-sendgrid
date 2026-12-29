import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Certificates: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public var certificates: Twilio.SendGrid.Path.V3.Sso.Certificates { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Sso.Certificates {
    public func create(publicCertificate: String, integrationId: String, enabled: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoCertificateBody {
        try await self.contract.v3.sso.certificates.create(
            TwilioSendGridContracts3.V3.Sso.Certificates.Request.Create(publicCertificate: publicCertificate, integrationId: integrationId, enabled: enabled)
        )
    }
}
