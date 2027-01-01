public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Campaign {
    public struct Schedules: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let campaignId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Campaign {
    public var schedules: Twilio.SendGrid.Path.V3.Campaign.Schedules { .init(contract: contract, campaignId: campaignId) }
}

extension Twilio.SendGrid.Path.V3.Campaign.Schedules {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Get {
        try await self.contract.v3.campaigns.schedules.get(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(sendAt: Int64, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create {
        try await self.contract.v3.campaigns.schedules.create(
            campaignId: self.campaignId,
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Create(sendAt: sendAt)
        )
    }

    public func update(sendAt: Int64, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Update {
        try await self.contract.v3.campaigns.schedules.update(
            campaignId: self.campaignId,
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Update(sendAt: sendAt)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.campaigns.schedules.delete(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
