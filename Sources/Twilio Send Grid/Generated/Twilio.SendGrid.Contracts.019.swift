public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser {
    public struct All: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser {
    public var all: Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser.All { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser.All {
    public func list(username: String) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All.Reply.List] {
        try await self.contract.v3.whitelabel.domains.subuser.all.list(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.All.Request.ListQuery(username: username))
    }
}
