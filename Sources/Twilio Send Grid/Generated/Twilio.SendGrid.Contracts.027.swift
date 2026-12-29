import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public struct Ip: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
        package let ip: String
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public func ip(_ ip: String) -> Twilio.SendGrid.Path.V3.Whitelabel.Domain.Ip { .init(contract: contract, id: id, ip: ip) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain.Ip {
    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf {
        try await self.contract.v3.whitelabel.domains.ips.delete(id: self.id, ip: self.ip, TwilioSendGridContracts1.V3.Whitelabel.Domains.Ips.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
