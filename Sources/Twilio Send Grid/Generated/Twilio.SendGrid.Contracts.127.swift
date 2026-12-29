public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips.Pool {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let poolName: String
    }
}

extension Twilio.SendGrid.Path.V3.Ips.Pool {
    public var ips: Twilio.SendGrid.Path.V3.Ips.Pool.Ips { .init(contract: contract, poolName: poolName) }
}

extension Twilio.SendGrid.Path.V3.Ips.Pool.Ips {
    public func create(ip: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Pools.Ips.Reply.Create {
        try await self.contract.v3.ips.pools.ips.create(poolName: self.poolName, TwilioSendGridContracts2.V3.Ips.Pools.Ips.Request.Create(ip: ip))
    }
}
