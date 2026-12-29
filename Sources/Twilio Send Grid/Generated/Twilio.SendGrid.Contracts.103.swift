public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.List {
    public struct Contacts: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.List {
    public var contacts: Twilio.SendGrid.Path.V3.Marketing.List.Contacts { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.List.Contacts {
    public func delete(contactIds: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Reply.Delete {
        try await self.contract.v3.marketing.lists.contacts.delete(id: self.id, TwilioSendGridContracts2.V3.Marketing.Lists.Contacts.Request.DeleteQuery(contactIds: contactIds))
    }
}
