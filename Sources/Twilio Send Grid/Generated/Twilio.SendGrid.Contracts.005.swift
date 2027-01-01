public import Twilio_Send_Grid_Contracts_1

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
        offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1],
        profile: Twilio.SendGrid.AccountProvisioningProfile? = nil,
        tTestAccount: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningAccountId {
        try await self.contract.v3.partners.accounts.create(
            TwilioSendGridContracts1.V3.Partners.Accounts.Request.CreateHeaders(tTestAccount: tTestAccount),
            TwilioSendGridContracts1.V3.Partners.Accounts.Request.Create(offerings: offerings, profile: profile)
        )
    }
}
