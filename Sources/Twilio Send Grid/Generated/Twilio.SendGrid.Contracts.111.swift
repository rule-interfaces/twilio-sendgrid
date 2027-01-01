public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public struct Whitelist: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public var whitelist: Twilio.SendGrid.Path.V3.AccessSettings.Whitelist { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.AccessSettings.Whitelist {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx {
        try await self.contract.v3.accessSettings.whitelist.list(TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        ips: [TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create.Ips],
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx {
        try await self.contract.v3.accessSettings.whitelist.create(
            TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create(ips: ips)
        )
    }

    public func delete(ids: [Int64]? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.accessSettings.whitelist.delete(
            TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders(ids: ids)
        )
    }
}
