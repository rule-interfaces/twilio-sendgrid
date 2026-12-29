public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct ApiKeys: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var apiKeys: Twilio.SendGrid.Path.V3.ApiKeys { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.ApiKeys {
    public func list(
        _ query: TwilioSendGridContracts1.V3.ApiKeys.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.List {
        try await self.contract.v3.apiKeys.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.ApiKeys.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.ApiKeys.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.ApiKeys.Reply.Create {
        try await self.contract.v3.apiKeys.create(headers, request)
    }
}
