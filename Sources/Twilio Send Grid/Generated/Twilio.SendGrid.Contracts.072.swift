public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public struct Identifiers: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public var identifiers: Twilio.SendGrid.Path.V3.Marketing.Contacts.Search.Identifiers { .init(contract: contract) }
}
