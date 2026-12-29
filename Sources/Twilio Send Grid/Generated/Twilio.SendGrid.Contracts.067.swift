public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Count: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public var count: Twilio.SendGrid.Path.V3.Marketing.Contacts.Count { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Count {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Count.Reply.Get { try await self.contract.v3.marketing.contacts.count.get() }
}
