import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips.Pool {
    public struct Ip: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let poolName: String
        package let ip: String
    }
}

extension Twilio.SendGrid.Path.V3.Ips.Pool {
    public func ip(_ ip: String) -> Twilio.SendGrid.Path.V3.Ips.Pool.Ip { .init(contract: contract, poolName: poolName, ip: ip) }
}

extension Twilio.SendGrid.Path.V3.Ips.Pool.Ip {
    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.ips.pools.ips.delete(poolName: self.poolName, ip: self.ip) }
}
