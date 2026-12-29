import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct Pools: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public var pools: Twilio.SendGrid.Path.V3.Ips.Pools { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Ips.Pools {
    public func list() async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.IpPools200] { try await self.contract.v3.ips.pools.list() }

    public func create(name: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpPools200 {
        try await self.contract.v3.ips.pools.create(TwilioSendGridContracts2.V3.Ips.Pools.Request.Create(name: name))
    }
}
