public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Teammate: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let username: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func teammate(_ username: String) -> Twilio.SendGrid.Path.V3.Teammate { .init(contract: contract, username: username) }
}

extension Twilio.SendGrid.Path.V3.Teammate {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Get {
        try await self.contract.v3.teammates.get(username: self.username, TwilioSendGridContracts3.V3.Teammates.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts3.V3.Teammates.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts3.V3.Teammates.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Update {
        try await self.contract.v3.teammates.update(username: self.username, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.teammates.delete(username: self.username, TwilioSendGridContracts3.V3.Teammates.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
