public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx {
        try await self.contract.v3.accessSettings.whitelist.create(headers, request)
    }

    public func delete(
        _ headers: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders2,
        _ request: TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteHeaders
    ) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.accessSettings.whitelist.delete(headers, request)
    }
}
