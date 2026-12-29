public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Designs {
    public struct PreBuilts: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Designs {
    public var preBuilts: Twilio.SendGrid.Path.V3.Designs.PreBuilts { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Designs.PreBuilts {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil, summary: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Designs.PreBuilts.Reply.List {
        try await self.contract.v3.designs.preBuilts.list(TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, summary: summary))
    }
}
