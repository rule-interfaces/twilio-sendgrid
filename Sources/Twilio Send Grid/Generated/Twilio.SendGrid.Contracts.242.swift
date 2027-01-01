public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Campaign.Schedules {
    public struct Test: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let campaignId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Campaign.Schedules {
    public var test: Twilio.SendGrid.Path.V3.Campaign.Schedules.Test { .init(contract: contract, campaignId: campaignId) }
}

extension Twilio.SendGrid.Path.V3.Campaign.Schedules.Test {
    public func create(
        to: Coder::Coder.Text<Email::Email.Address>,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Reply.Create {
        try await self.contract.v3.campaigns.schedules.test.create(
            campaignId: self.campaignId,
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.Create(to: to)
        )
    }
}
