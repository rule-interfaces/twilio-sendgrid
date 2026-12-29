public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Scopes: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var scopes: Twilio.SendGrid.Path.V3.Scopes { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Scopes {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Scopes.Reply.Get {
        try await self.contract.v3.scopes.get(TwilioSendGridContracts3.V3.Scopes.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
