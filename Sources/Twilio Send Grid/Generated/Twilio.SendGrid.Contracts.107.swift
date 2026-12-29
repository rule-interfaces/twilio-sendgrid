public import Coder
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Singlesend: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func singlesend(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Singlesend { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesend {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse { try await self.contract.v3.marketing.singlesends.get(id: self.id) }

    public func duplicate(name: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse {
        try await self.contract.v3.marketing.singlesends.duplicate(id: self.id, TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Duplicate(name: name))
    }

    public func update(
        name: String,
        categories: [String]? = nil,
        sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.SendTo? = nil,
        emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update.EmailConfig? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse {
        try await self.contract.v3.marketing.singlesends.update(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Update(name: name, categories: categories, sendAt: sendAt, sendTo: sendTo, emailConfig: emailConfig)
        )
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.marketing.singlesends.delete(id: self.id) }
}
