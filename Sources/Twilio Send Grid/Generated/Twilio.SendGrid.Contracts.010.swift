public import Coder
public import IETF_RFC_791
public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let accountId: String
    }
}

extension Twilio.SendGrid.Path.V3.Partners.Account {
    public var ips: Twilio.SendGrid.Path.V3.Partners.Account.Ips { .init(contract: contract, accountId: accountId) }
}

extension Twilio.SendGrid.Path.V3.Partners.Account.Ips {
    public func get(
        limit: Int64? = nil,
        offset: Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Get {
        try await self.contract.v3.partners.accounts.ips.get(accountId: self.accountId, TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.GetQuery(limit: limit, offset: offset))
    }

    public func create(
        count: Int64,
        region: TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create.Region
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Reply.Create {
        try await self.contract.v3.partners.accounts.ips.create(accountId: self.accountId, TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Create(count: count, region: region))
    }

    public func delete(ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.partners.accounts.ips.delete(accountId: self.accountId, TwilioSendGridContracts1.V3.Partners.Accounts.Ips.Request.Delete(ips: ips))
    }
}
