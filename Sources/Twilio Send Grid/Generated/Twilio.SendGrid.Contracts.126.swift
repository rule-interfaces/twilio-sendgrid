public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct Pool: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let poolName: String
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public func pool(_ poolName: String) -> Twilio.SendGrid.Path.V3.Ips.Pool { .init(contract: contract, poolName: poolName) }
}

extension Twilio.SendGrid.Path.V3.Ips.Pool {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Pools.Reply.Get { try await self.contract.v3.ips.pools.get(poolName: self.poolName) }

    public func replace(name: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpPools200 {
        try await self.contract.v3.ips.pools.replace(poolName: self.poolName, TwilioSendGridContracts2.V3.Ips.Pools.Request.Replace(name: name))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.ips.pools.delete(poolName: self.poolName) }
}
