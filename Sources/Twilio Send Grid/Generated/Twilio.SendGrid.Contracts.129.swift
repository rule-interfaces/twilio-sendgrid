public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Campaigns: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var campaigns: Twilio.SendGrid.Path.V3.Campaigns { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Campaigns {
    public func list(
        _ query: TwilioSendGridContracts2.V3.Campaigns.Request.ListQuery,
        _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Reply.List {
        try await self.contract.v3.campaigns.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.Campaigns.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Campaigns2xx {
        try await self.contract.v3.campaigns.create(headers, request)
    }
}
