public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Devices {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Devices {
    public var stats: Twilio.SendGrid.Path.V3.Devices.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Devices.Stats {
    public func list(
        startDate: String,
        aggregatedBy: TwilioSendGridContracts3.V3.Devices.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Devices.Stats.Reply.List] {
        try await self.contract.v3.devices.stats.list(
            TwilioSendGridContracts3.V3.Devices.Stats.Request.ListQuery(startDate: startDate, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts3.V3.Devices.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
