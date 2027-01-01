import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Integration: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public func integration(_ id: String) -> Twilio.SendGrid.Path.V3.Sso.Integration { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Sso.Integration {
    public func get(si: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration {
        try await self.contract.v3.sso.integrations.get(id: self.id, TwilioSendGridContracts3.V3.Sso.Integrations.Request.GetQuery(si: si))
    }

    public func update(
        name: String,
        enabled: Bool,
        signinUrl: String,
        signoutUrl: String,
        entityId: String,
        si: Bool? = nil,
        completedIntegration: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration {
        try await self.contract.v3.sso.integrations.update(
            id: self.id,
            TwilioSendGridContracts3.V3.Sso.Integrations.Request.UpdateQuery(si: si),
            TwilioSendGridContracts3.V3.Sso.Integrations.Request.Update(
                name: name,
                enabled: enabled,
                signinUrl: signinUrl,
                signoutUrl: signoutUrl,
                entityId: entityId,
                completedIntegration: completedIntegration
            )
        )
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.sso.integrations.delete(id: self.id) }
}
