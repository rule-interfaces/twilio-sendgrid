public import HTTP
public import HTTP_Router_Reply
import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners {
    public struct Account: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let accountId: String
    }
}

extension Twilio.SendGrid.Path.V3.Partners {
    public func account(_ accountId: String) -> Twilio.SendGrid.Path.V3.Partners.Account { .init(contract: contract, accountId: accountId) }
}

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.partners.accounts.delete(accountId: self.accountId) }

    public func sso() async throws(Twilio.SendGrid.Failure) { _ = try await self.contract.v3.partners.accounts.sso(accountId: self.accountId) }

    public func ssoReply() async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> {
        try await self.contract.v3.partners.accounts.sso(accountId: self.accountId)
    }
}
