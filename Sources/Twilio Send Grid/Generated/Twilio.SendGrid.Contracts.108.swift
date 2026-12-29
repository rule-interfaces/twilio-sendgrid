public import Coder
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Singlesend {
    public struct Schedule: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesend {
    public var schedule: Twilio.SendGrid.Path.V3.Marketing.Singlesend.Schedule { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesend.Schedule {
    public func create(sendAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Reply.Create {
        try await self.contract.v3.marketing.singlesends.schedule.create(id: self.id, TwilioSendGridContracts2.V3.Marketing.Singlesends.Schedule.Request.Create(sendAt: sendAt))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendSchedule { try await self.contract.v3.marketing.singlesends.schedule.delete(id: self.id) }
}
