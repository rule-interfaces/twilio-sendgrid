public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3 {
    public struct ApiKeys: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var apiKeys: Twilio.SendGrid.Path.V3.ApiKeys { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.ApiKeys {
    public func list(limit: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.List {
        try await self.contract.v3.apiKeys.list(TwilioSendGridContracts1.V3.ApiKeys.Request.ListQuery(limit: limit), TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(name: String, scopes: [String]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.Create {
        try await self.contract.v3.apiKeys.create(
            TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.ApiKeys.Request.Create(name: name, scopes: scopes)
        )
    }
}
