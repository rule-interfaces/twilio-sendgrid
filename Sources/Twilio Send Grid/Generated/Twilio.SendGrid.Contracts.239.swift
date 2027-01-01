public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3 {
    public struct Campaign: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let campaignId: Int64
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func campaign(_ campaignId: Int64) -> Twilio.SendGrid.Path.V3.Campaign { .init(contract: contract, campaignId: campaignId) }
}

extension Twilio.SendGrid.Path.V3.Campaign {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Reply.Get {
        try await self.contract.v3.campaigns.get(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        title: String,
        subject: String,
        categories: [String],
        htmlContent: String,
        plainContent: String,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Campaigns2xx {
        try await self.contract.v3.campaigns.update(
            campaignId: self.campaignId,
            TwilioSendGridContracts2.V3.Campaigns.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Campaigns.Request.Update(title: title, subject: subject, categories: categories, htmlContent: htmlContent, plainContent: plainContent)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.campaigns.delete(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
