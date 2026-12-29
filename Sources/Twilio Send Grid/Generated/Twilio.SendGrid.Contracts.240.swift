public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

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

    public func create(
        _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Create {
        try await self.contract.v3.campaigns.schedules.create(campaignId: self.campaignId, headers, request)
    }

    public func update(
        _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Reply.Update {
        try await self.contract.v3.campaigns.schedules.update(campaignId: self.campaignId, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.campaigns.schedules.delete(campaignId: self.campaignId, TwilioSendGridContracts2.V3.Campaigns.Schedules.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
