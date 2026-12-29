import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public struct Offerings: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let accountId: String
    }
}

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public var offerings: Twilio.SendGrid.Path.V3.Partners.Account.Offerings { .init(contract: contract, accountId: accountId) }
}

extension Twilio.SendGrid.Path.V3.Partners.Account.Offerings {
    public func list() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningAssignedOfferingList {
        try await self.contract.v3.partners.accounts.offerings.list(accountId: self.accountId)
    }

    public func replace(offerings: [Twilio.SendGrid.AccountProvisioningOfferingV1]) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningOfferingList {
        try await self.contract.v3.partners.accounts.offerings.replace(accountId: self.accountId, TwilioSendGridContracts1.V3.Partners.Accounts.Offerings.Request.Replace(offerings: offerings))
    }
}
