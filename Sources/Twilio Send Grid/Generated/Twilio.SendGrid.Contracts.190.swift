public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailboxProviders {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailboxProviders {
    public var stats: Twilio.SendGrid.Path.V3.MailboxProviders.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailboxProviders.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.MailboxProviders.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.MailboxProviders.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.MailboxProviders.Stats.Reply.List] {
        try await self.contract.v3.mailboxProviders.stats.list(query, headers)
    }
}
