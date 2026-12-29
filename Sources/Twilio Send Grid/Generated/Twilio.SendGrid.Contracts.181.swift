public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Categories {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Categories {
    public var stats: Twilio.SendGrid.Path.V3.Categories.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.CategoryStats] {
        try await self.contract.v3.categories.stats.list(query, headers)
    }
}
