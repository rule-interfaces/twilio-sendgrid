public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Browsers {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Browsers {
    public var stats: Twilio.SendGrid.Path.V3.Browsers.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Browsers.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Browsers.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Browsers.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Browsers.Stats.Reply.List] {
        try await self.contract.v3.browsers.stats.list(query, headers)
    }
}
