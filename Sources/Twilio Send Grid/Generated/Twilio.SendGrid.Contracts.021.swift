public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public struct Default: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public var `default`: Twilio.SendGrid.Path.V3.Whitelabel.Links.Default { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links.Default {
    public func get(
        _ query: TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetQuery,
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Links.Default.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.`default`.get(query, headers)
    }
}
