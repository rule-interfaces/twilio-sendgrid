public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public struct Emails: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public var emails: Twilio.SendGrid.Path.V3.Marketing.Contacts.Search.Emails { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search.Emails {
    public func get(
        emails: [String],
        phoneNumberId: String? = nil,
        externalId: String? = nil,
        anonymousId: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Reply.Get {
        try await self.contract.v3.marketing.contacts.search.emails.get(
            TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Emails.Request.Get(emails: emails, phoneNumberId: phoneNumberId, externalId: externalId, anonymousId: anonymousId)
        )
    }
}
