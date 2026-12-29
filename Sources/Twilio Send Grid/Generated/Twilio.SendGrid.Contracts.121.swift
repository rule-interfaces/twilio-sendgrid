public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct Warmup: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public var warmup: Twilio.SendGrid.Path.V3.Ips.Warmup { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Ips.Warmup {
    public func list() async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.List] { try await self.contract.v3.ips.warmup.list() }

    public func create(ip: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Warmup.Reply.Create] {
        try await self.contract.v3.ips.warmup.create(TwilioSendGridContracts2.V3.Ips.Warmup.Request.Create(ip: ip))
    }
}
