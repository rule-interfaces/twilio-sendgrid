public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public struct Default: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public var `default`: Twilio.SendGrid.Path.V3.Whitelabel.Domains.Default { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains.Default {
    public func list(
        _ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Default.Reply.List] {
        try await self.contract.v3.whitelabel.domains.`default`.list(query, headers)
    }
}
