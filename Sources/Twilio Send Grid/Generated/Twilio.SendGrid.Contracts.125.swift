public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct WarmingUp: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let ipAddress: String
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public func warmingUp(_ ipAddress: String) -> Twilio.SendGrid.Path.V3.Ips.WarmingUp { .init(contract: contract, ipAddress: ipAddress) }
}

extension Twilio.SendGrid.Path.V3.Ips.WarmingUp {
    public func get() async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.Get] { try await self.contract.v3.ips.warmup.get(ipAddress: self.ipAddress) }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.ips.warmup.delete(ipAddress: self.ipAddress) }
}
