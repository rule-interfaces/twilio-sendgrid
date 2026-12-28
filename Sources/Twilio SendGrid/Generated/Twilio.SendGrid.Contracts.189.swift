public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct MailboxProviders: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var mailboxProviders: Twilio.SendGrid.Path.V3.MailboxProviders { .init(contract: contract) }
}
