public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Domains: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public var domains: Twilio.SendGrid.Path.V3.Whitelabel.Domains { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public func list(
        _ query: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListQuery,
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.List] {
        try await self.contract.v3.whitelabel.domains.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomain {
        try await self.contract.v3.whitelabel.domains.create(headers, request)
    }
}
