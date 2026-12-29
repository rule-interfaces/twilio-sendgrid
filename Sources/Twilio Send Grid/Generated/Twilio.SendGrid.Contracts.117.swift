public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps.Ip {
    public struct Subusers: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let ip: String
    }
}

extension Twilio.SendGrid.Path.V3.SendIps.Ip {
    public var subusers: Twilio.SendGrid.Path.V3.SendIps.Ip.Subusers { .init(contract: contract, ip: ip) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Ip.Subusers {
    public func list(afterKey: Int64? = nil, limit: Int64? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Reply.List {
        try await self.contract.v3.sendIps.ips.subusers.list(ip: self.ip, TwilioSendGridContracts2.V3.SendIps.Ips.Subusers.Request.ListQuery(afterKey: afterKey, limit: limit))
    }
}
