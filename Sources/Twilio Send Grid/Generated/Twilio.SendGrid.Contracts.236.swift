public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3 {
    public struct ApiKey: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let apiKeyId: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func apiKey(_ apiKeyId: String) -> Twilio.SendGrid.Path.V3.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Twilio.SendGrid.Path.V3.ApiKey {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.Get {
        try await self.contract.v3.apiKeys.get(apiKeyId: self.apiKeyId, TwilioSendGridContracts1.V3.ApiKeys.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func replace(name: String, scopes: [String]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ApiKeyResponse {
        try await self.contract.v3.apiKeys.replace(
            apiKeyId: self.apiKeyId,
            TwilioSendGridContracts1.V3.ApiKeys.Request.ReplaceHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.ApiKeys.Request.Replace(name: name, scopes: scopes)
        )
    }

    public func update(name: String, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ApiKeyResponse {
        try await self.contract.v3.apiKeys.update(
            apiKeyId: self.apiKeyId,
            TwilioSendGridContracts1.V3.ApiKeys.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.ApiKeys.Request.Update(name: name)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.apiKeys.delete(apiKeyId: self.apiKeyId, TwilioSendGridContracts1.V3.ApiKeys.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
