public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public struct State: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let accountId: String
    }
}

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public var state: Twilio.SendGrid.Path.V3.Partners.Account.State { .init(contract: contract, accountId: accountId) }
}

extension Twilio.SendGrid.Path.V3.Partners.Account.State {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningStateRead { try await self.contract.v3.partners.accounts.state.get(accountId: self.accountId) }

    public func replace(state: TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace.State) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.partners.accounts.state.replace(accountId: self.accountId, TwilioSendGridContracts1.V3.Partners.Accounts.State.Request.Replace(state: state))
    }
}
