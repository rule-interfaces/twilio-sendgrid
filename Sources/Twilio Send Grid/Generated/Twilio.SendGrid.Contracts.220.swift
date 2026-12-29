public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Teammates {
    public struct Pending: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Teammates {
    public var pending: Twilio.SendGrid.Path.V3.Teammates.Pending { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Teammates.Pending {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Pending.Reply.List {
        try await self.contract.v3.teammates.pending.list(TwilioSendGridContracts3.V3.Teammates.Pending.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }
}
