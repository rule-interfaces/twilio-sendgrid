public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Teammates: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var teammates: Twilio.SendGrid.Path.V3.Teammates { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Teammates {
    public func list(
        _ query: TwilioSendGridContracts3.V3.Teammates.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.List {
        try await self.contract.v3.teammates.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Teammates.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Create {
        try await self.contract.v3.teammates.create(headers, request)
    }
}
