public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var ips: Twilio.SendGrid.Path.V3.Whitelabel.Ips { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Ips {
    public func list(
        _ query: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.ReverseDns] {
        try await self.contract.v3.whitelabel.ips.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ReverseDns {
        try await self.contract.v3.whitelabel.ips.create(headers, request)
    }
}
