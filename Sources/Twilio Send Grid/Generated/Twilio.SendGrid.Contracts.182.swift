public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public struct Sums: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public var sums: Twilio.SendGrid.Path.V3.Categories.Stats.Sums { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats.Sums {
    public func get(
        _ query: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.CategoryStats {
        try await self.contract.v3.categories.stats.sums.get(query, headers)
    }
}
