public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Sender: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func sender(_ id: Int64) -> Twilio.SendGrid.Path.V3.Marketing.Sender { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Sender {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.get(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.update(id: self.id, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.senders.delete(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func resendVerification(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.senders.resendVerification(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders(onBehalfOf: onBehalfOf))
    }
}
