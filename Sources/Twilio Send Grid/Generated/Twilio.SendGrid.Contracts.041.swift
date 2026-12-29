public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Account: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var account: Twilio.SendGrid.Path.V3.User.Account { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Account {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Account.Reply.Get {
        try await self.contract.v3.user.account.get(TwilioSendGridContracts1.V3.User.Account.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
