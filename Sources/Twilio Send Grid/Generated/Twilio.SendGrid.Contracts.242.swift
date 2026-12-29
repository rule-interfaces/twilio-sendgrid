public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Schedules.Test.Reply.Create {
        try await self.contract.v3.campaigns.schedules.test.create(campaignId: self.campaignId, headers, request)
    }
}
