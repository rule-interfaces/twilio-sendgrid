public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.List.Contacts {
    public struct Count: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.List.Contacts {
    public var count: Twilio.SendGrid.Path.V3.Marketing.List.Contacts.Count { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.List.Contacts.Count {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Count.Reply.Get {
        try await self.contract.v3.marketing.lists.contacts.count.get(id: self.id)
    }
}
