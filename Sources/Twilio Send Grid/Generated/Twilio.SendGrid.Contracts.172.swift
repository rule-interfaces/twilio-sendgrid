import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Integrations: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public var integrations: Twilio.SendGrid.Path.V3.Sso.Integrations { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Sso.Integrations {
    public func list(si: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.SsoIntegration] {
        try await self.contract.v3.sso.integrations.list(TwilioSendGridContracts3.V3.Sso.Integrations.Request.ListQuery(si: si))
    }

    public func create(
        name: String,
        enabled: Bool,
        signinUrl: String,
        signoutUrl: String,
        entityId: String,
        completedIntegration: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SsoIntegration {
        try await self.contract.v3.sso.integrations.create(
            TwilioSendGridContracts3.V3.Sso.Integrations.Request.Create(
                name: name,
                enabled: enabled,
                signinUrl: signinUrl,
                signoutUrl: signoutUrl,
                entityId: entityId,
                completedIntegration: completedIntegration
            )
        )
    }
}
