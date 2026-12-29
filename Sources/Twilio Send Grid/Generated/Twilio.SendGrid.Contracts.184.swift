public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Clients {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Clients {
    public var stats: Twilio.SendGrid.Path.V3.Clients.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Clients.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery] {
        try await self.contract.v3.clients.stats.list(query, headers)
    }
}
