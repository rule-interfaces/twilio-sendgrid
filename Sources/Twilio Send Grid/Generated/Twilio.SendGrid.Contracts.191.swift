public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var stats: Twilio.SendGrid.Path.V3.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Stats.Reply.List] {
        try await self.contract.v3.stats.list(query, headers)
    }
}
