public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Batch: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public var batch: Twilio.SendGrid.Path.V3.Marketing.Contacts.Batch { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Batch {
    public func get(ids: [String]) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Reply.Get {
        try await self.contract.v3.marketing.contacts.batch.get(TwilioSendGridContracts2.V3.Marketing.Contacts.Batch.Request.Get(ids: ids))
    }
}
