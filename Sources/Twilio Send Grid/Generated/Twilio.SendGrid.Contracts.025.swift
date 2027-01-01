import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public var ips: Twilio.SendGrid.Path.V3.Whitelabel.Domain.Ips { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain.Ips {
    public func create(ip: String, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf {
        try await self.contract.v3.whitelabel.domains.ips.create(
            id: self.id,
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.Create(ip: ip)
        )
    }
}
