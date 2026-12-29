public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps {
    public struct Pools: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.SendIps {
    public var pools: Twilio.SendGrid.Path.V3.SendIps.Pools { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Pools {
    public func list(
        limit: Int64? = nil,
        afterKey: Int64? = nil,
        ip: String? = nil,
        region: TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery.Region? = nil,
        includeRegion: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.List {
        try await self.contract.v3.sendIps.pools.list(
            TwilioSendGridContracts2.V3.SendIps.Pools.Request.ListQuery(limit: limit, afterKey: afterKey, ip: ip, region: region, includeRegion: includeRegion)
        )
    }

    public func create(name: String, ips: [String]? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Pools.Reply.Create {
        try await self.contract.v3.sendIps.pools.create(TwilioSendGridContracts2.V3.SendIps.Pools.Request.Create(name: name, ips: ips))
    }
}
