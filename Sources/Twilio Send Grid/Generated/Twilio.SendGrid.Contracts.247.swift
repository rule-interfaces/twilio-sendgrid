public import Twilio_Send_Grid_Contracts_3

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
        startDate: String,
        endDate: String? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery.AggregatedBy? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListClientType] {
        try await self.contract.v3.clients.stats.list(
            clientType: self.clientType,
            TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeQuery(startDate: startDate, endDate: endDate, aggregatedBy: aggregatedBy),
            TwilioSendGridContracts3.V3.Clients.Stats.Request.ListClientTypeHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
