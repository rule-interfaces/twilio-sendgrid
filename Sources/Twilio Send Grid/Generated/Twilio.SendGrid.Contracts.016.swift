public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Domains: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var domains: Twilio.SendGrid.Path.V3.Whitelabel.Domains { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        excludeSubusers: Bool? = nil,
        username: String? = nil,
        domain: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List] {
        try await self.contract.v3.whitelabel.domains.list(
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListQuery(limit: limit, offset: offset, excludeSubusers: excludeSubusers, username: username, domain: domain),
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(
        domain: String,
        subdomain: String? = nil,
        username: String? = nil,
        ips: [String]? = nil,
        customSpf: Bool? = nil,
        default: Bool? = nil,
        automaticSecurity: Bool? = nil,
        customDkimSelector: String? = nil,
        region: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomain {
        try await self.contract.v3.whitelabel.domains.create(
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Create(
                domain: domain,
                subdomain: subdomain,
                username: username,
                ips: ips,
                customSpf: customSpf,
                default: `default`,
                automaticSecurity: automaticSecurity,
                customDkimSelector: customDkimSelector,
                region: region
            )
        )
    }
}
