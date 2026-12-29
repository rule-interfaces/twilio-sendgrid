public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Campaign.Schedules {
    public struct Now: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let campaignId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Campaign.Schedules {
    public var now: Twilio.SendGrid.Path.V3.Campaign.Schedules.Now { .init(contract: contract, campaignId: campaignId) }
}

extension Twilio.SendGrid.Path.V3.Campaign.Schedules.Now {
    public func create(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Reply.Create {
        try await self.contract.v3.campaigns.schedules.now.create(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Schedules.Now.Request.CreateHeaders(onBehalfOf: onBehalfOf))
    }
}
