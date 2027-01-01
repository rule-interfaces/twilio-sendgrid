import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var ips: Twilio.SendGrid.Path.V3.Whitelabel.Ips { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Ips {
    public func list(limit: Int64? = nil, offset: Int64? = nil, ip: String? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ReverseDns] {
        try await self.contract.v3.whitelabel.ips.list(
            TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListQuery(limit: limit, offset: offset, ip: ip),
            TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(ip: String, domain: String, subdomain: String? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ReverseDns {
        try await self.contract.v3.whitelabel.ips.create(
            TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.Create(ip: ip, domain: domain, subdomain: subdomain)
        )
    }
}
