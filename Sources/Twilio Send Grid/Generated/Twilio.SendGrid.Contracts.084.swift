public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Singlesends: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var singlesends: Twilio.SendGrid.Path.V3.Marketing.Singlesends { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Reply.List {
        try await self.contract.v3.marketing.singlesends.list(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        name: String,
        categories: [String]? = nil,
        sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sendTo: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.SendTo? = nil,
        emailConfig: TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create.EmailConfig? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendResponse {
        try await self.contract.v3.marketing.singlesends.create(
            TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.Create(name: name, categories: categories, sendAt: sendAt, sendTo: sendTo, emailConfig: emailConfig)
        )
    }

    public func delete(ids: Twilio.SendGrid.Joined<String>? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.singlesends.delete(TwilioSendGridContracts2.V3.Marketing.Singlesends.Request.DeleteQuery(ids: ids))
    }
}
