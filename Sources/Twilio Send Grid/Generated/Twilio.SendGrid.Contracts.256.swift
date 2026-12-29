public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Teammate {
    public struct SubuserAccess: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let username: String
    }
}

extension Twilio.SendGrid.Path.V3.Teammate {
    public var subuserAccess: Twilio.SendGrid.Path.V3.Teammate.SubuserAccess { .init(contract: contract, username: username) }
}

extension Twilio.SendGrid.Path.V3.Teammate.SubuserAccess {
    public func get(afterSubuserId: Int64? = nil, limit: Int64? = nil, username: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Reply.Get {
        try await self.contract.v3.teammates.subuserAccess.get(
            username: self.username,
            TwilioSendGridContracts3.V3.Teammates.SubuserAccess.Request.GetQuery(afterSubuserId: afterSubuserId, limit: limit, username: username)
        )
    }
}
