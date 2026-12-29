public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Client {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let clientType: String
    }
}

extension Twilio.SendGrid.Path.V3.Client {
    public var stats: Twilio.SendGrid.Path.V3.Client.Stats { .init(contract: contract, clientType: clientType) }
}

extension Twilio.SendGrid.Path.V3.Client.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery,
        _ headers: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType] {
        try await self.contract.v3.clients.stats.list(clientType: self.clientType, query, headers)
    }
}
