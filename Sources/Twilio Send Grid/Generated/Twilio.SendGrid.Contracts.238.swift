public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct IpAddress: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let ipAddress: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func ipAddress(_ ipAddress: String) -> Twilio.SendGrid.Path.V3.IpAddress { .init(contract: contract, ipAddress: ipAddress) }
}

extension Twilio.SendGrid.Path.V3.IpAddress {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Reply.Get { try await self.contract.v3.ips.get(ipAddress: self.ipAddress) }
}
