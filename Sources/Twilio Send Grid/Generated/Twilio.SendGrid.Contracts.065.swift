public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Contacts: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var contacts: Twilio.SendGrid.Path.V3.Marketing.Contacts { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.Get { try await self.contract.v3.marketing.contacts.get() }

    public func addOrUpdate(
        contacts: [Twilio.SendGrid.ContactRequest],
        listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.AddOrUpdate {
        try await self.contract.v3.marketing.contacts.addOrUpdate(TwilioSendGridContracts2.V3.Marketing.Contacts.Request.AddOrUpdate(contacts: contacts, listIds: listIds))
    }

    public func delete(deleteAllContacts: String? = nil, ids: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Reply.Delete {
        try await self.contract.v3.marketing.contacts.delete(TwilioSendGridContracts2.V3.Marketing.Contacts.Request.DeleteQuery(deleteAllContacts: deleteAllContacts, ids: ids))
    }
}
