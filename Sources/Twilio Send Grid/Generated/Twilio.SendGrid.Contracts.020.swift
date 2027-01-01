public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Links: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var links: Twilio.SendGrid.Path.V3.Whitelabel.Links { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public func list(limit: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.LinkBranding200] {
        try await self.contract.v3.whitelabel.links.list(
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListQuery(limit: limit),
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(
        domain: String,
        subdomain: String? = nil,
        default: Bool? = nil,
        region: TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create.Region? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.create(
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Create(domain: domain, subdomain: subdomain, default: `default`, region: region)
        )
    }
}
