public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Search: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public var search: Twilio.SendGrid.Path.V3.Marketing.Contacts.Search { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public func create(query: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Reply.Create {
        try await self.contract.v3.marketing.contacts.search.create(TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Request.Create(query: query))
    }
}
