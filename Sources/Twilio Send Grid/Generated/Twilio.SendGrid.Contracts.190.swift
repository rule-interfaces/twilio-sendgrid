public import Twilio_Send_Grid_Contracts_3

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
        startDate: String,
        mailboxProviders: String? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.MailboxProviders.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.MailboxProviders.Stats.Reply.List] {
        try await self.contract.v3.mailboxProviders.stats.list(
            TwilioSendGridContracts3.V3.MailboxProviders.Stats.Request.ListQuery(startDate: startDate, mailboxProviders: mailboxProviders, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts3.V3.MailboxProviders.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
