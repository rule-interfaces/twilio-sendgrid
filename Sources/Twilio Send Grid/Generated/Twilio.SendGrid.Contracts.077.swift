public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Lists: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var lists: Twilio.SendGrid.Path.V3.Marketing.Lists { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Lists {
    public func list(pageSize: Double? = nil, pageToken: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Reply.List {
        try await self.contract.v3.marketing.lists.list(TwilioSendGridContracts2.V3.Marketing.Lists.Request.ListQuery(pageSize: pageSize, pageToken: pageToken))
    }

    public func create(name: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.List {
        try await self.contract.v3.marketing.lists.create(TwilioSendGridContracts2.V3.Marketing.Lists.Request.Create(name: name))
    }
}
