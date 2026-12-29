public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public var stats: Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Stats {
    public func list(
        _ query: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List] {
        try await self.contract.v3.user.webhooks.parse.stats.list(query, headers)
    }
}
