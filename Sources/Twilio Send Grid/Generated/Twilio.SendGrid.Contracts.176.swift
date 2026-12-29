import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso.Integration {
    public struct Certificates: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Sso.Integration {
    public var certificates: Twilio.SendGrid.Path.V3.Sso.Integration.Certificates { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Sso.Integration.Certificates {
    public func list() async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SsoCertificateBody] { try await self.contract.v3.sso.integrations.certificates.list(id: self.id) }
}
