public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Links: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var links: Twilio.SendGrid.Path.V3.Whitelabel.Links { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public func list(
        _ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.LinkBranding200] {
        try await self.contract.v3.whitelabel.links.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.create(headers, request)
    }
}
