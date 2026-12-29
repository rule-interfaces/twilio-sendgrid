public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners {
    public struct Accounts: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Partners {
    public var accounts: Twilio.SendGrid.Path.V3.Partners.Accounts { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Partners.Accounts {
    public func list(offset: String? = nil, limit: Int64? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Reply.List {
        try await self.contract.v3.partners.accounts.list(TwilioSendGridContracts1.V3.Partners.Accounts.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(
        _ headers: TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.Partners.Accounts.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningAccountId {
        try await self.contract.v3.partners.accounts.create(headers, request)
    }
}
