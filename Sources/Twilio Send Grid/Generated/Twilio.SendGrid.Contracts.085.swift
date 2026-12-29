public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends {
    public struct Categories: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends {
    public var categories: Twilio.SendGrid.Path.V3.Marketing.Singlesends.Categories { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends.Categories {
    public func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Categories.Reply.List {
        try await self.contract.v3.marketing.singlesends.categories.list()
    }
}
