public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps {
    public struct Pool: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let poolid: String
    }
}

extension Twilio.SendGrid.Path.V3.SendIps {
    public func pool(_ poolid: String) -> Twilio.SendGrid.Path.V3.SendIps.Pool { .init(contract: contract, poolid: poolid) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Pool {
    public func get(includeRegion: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Get {
        try await self.contract.v3.sendIps.pools.get(poolid: self.poolid, TwilioSendGridContracts2.V3.SendIps.Pools.Request.GetQuery(includeRegion: includeRegion))
    }

    public func replace(name: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Replace {
        try await self.contract.v3.sendIps.pools.replace(poolid: self.poolid, TwilioSendGridContracts2.V3.SendIps.Pools.Request.Replace(name: name))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.sendIps.pools.delete(poolid: self.poolid) }

    public func ipsBatchAdd(ips: [String]) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.IpsBatchAdd {
        try await self.contract.v3.sendIps.pools.ipsBatchAdd(poolid: self.poolid, TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchAdd(ips: ips))
    }

    public func ipsBatchDelete(ips: [String]) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.sendIps.pools.ipsBatchDelete(poolid: self.poolid, TwilioSendGridContracts2.V3.SendIps.Pools.Request.IpsBatchDelete(ips: ips))
    }
}
