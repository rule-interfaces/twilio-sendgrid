public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subusers {
    public struct Reputations: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Subusers {
    public var reputations: Twilio.SendGrid.Path.V3.Subusers.Reputations { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Subusers.Reputations {
    public func list(usernames: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Subusers.Reputations.Reply.List] {
        try await self.contract.v3.subusers.reputations.list(TwilioSendGridContracts3.V3.Subusers.Reputations.Request.ListQuery(usernames: usernames))
    }
}
