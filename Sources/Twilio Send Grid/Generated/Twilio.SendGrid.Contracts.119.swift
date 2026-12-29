public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps.Pool {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let poolid: String
    }
}

extension Twilio.SendGrid.Path.V3.SendIps.Pool {
    public var ips: Twilio.SendGrid.Path.V3.SendIps.Pool.Ips { .init(contract: contract, poolid: poolid) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Pool.Ips {
    public func list(limit: Int64? = nil, afterKey: Int64? = nil, includeRegion: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Reply.List {
        try await self.contract.v3.sendIps.pools.ips.list(
            poolid: self.poolid,
            TwilioSendGridContracts2.V3.SendIps.Pools.Ips.Request.ListQuery(limit: limit, afterKey: afterKey, includeRegion: includeRegion)
        )
    }
}
