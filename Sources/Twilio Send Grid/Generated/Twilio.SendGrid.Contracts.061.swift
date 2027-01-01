public import Twilio_Send_Grid_Contracts_1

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
        name: String? = nil,
        oauth: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Oauth? = nil,
        signature: TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update.Signature? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Update {
        try await self.contract.v3.user.webhooks.security.policies.update(
            id: self.id,
            TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.Update(name: name, oauth: oauth, signature: signature)
        )
    }

    public func delete(force: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Reply.Delete {
        try await self.contract.v3.user.webhooks.security.policies.delete(
            id: self.id,
            TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteQuery(force: force),
            TwilioSendGridContracts1.V3.User.Webhooks.Security.Policies.Request.DeleteHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
