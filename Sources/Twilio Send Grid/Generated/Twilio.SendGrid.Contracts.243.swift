public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Sender: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let senderId: Int64
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func sender(_ senderId: Int64) -> Twilio.SendGrid.Path.V3.Sender { .init(contract: contract, senderId: senderId) }
}

extension Twilio.SendGrid.Path.V3.Sender {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.get(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts3.V3.Senders.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.update(senderId: self.senderId, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.senders.delete(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func resendVerification(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.senders.resendVerification(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders(onBehalfOf: onBehalfOf))
    }
}
