public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Profile: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var profile: Twilio.SendGrid.Path.V3.User.Profile { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Profile {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Profile.Reply.Get {
        try await self.contract.v3.user.profile.get(TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Profile.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.UserProfile {
        try await self.contract.v3.user.profile.update(headers, request)
    }
}
