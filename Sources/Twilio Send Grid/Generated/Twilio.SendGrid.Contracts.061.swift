public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security {
    public struct Policy: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security {
    public func policy(_ id: String) -> Twilio.SendGrid.Path.V3.User.Webhooks.Security.Policy { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Security.Policy {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Get {
        try await self.contract.v3.user.webhooks.security.policies.get(id: self.id, TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update {
        try await self.contract.v3.user.webhooks.security.policies.update(id: self.id, headers, request)
    }

    public func delete(
        _ query: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteQuery,
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Delete {
        try await self.contract.v3.user.webhooks.security.policies.delete(id: self.id, query, headers)
    }
}
