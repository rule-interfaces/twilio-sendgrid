public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Devices {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Devices {
    public var stats: Twilio.SendGrid.Path.V3.Devices.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Devices.Stats {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Devices.Stats.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Devices.Stats.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Devices.Stats.Reply.List] {
        try await self.contract.v3.devices.stats.list(query, headers)
    }
}
