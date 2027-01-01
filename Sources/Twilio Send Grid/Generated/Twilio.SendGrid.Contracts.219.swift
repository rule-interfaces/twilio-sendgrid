public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Teammates: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var teammates: Twilio.SendGrid.Path.V3.Teammates { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Teammates {
    public func list(limit: Int64? = nil, offset: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.List {
        try await self.contract.v3.teammates.list(
            TwilioSendGridContracts3.V3.Teammates.Request.ListQuery(limit: limit, offset: offset),
            TwilioSendGridContracts3.V3.Teammates.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(email: String, scopes: [String], isAdmin: Bool, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Reply.Create {
        try await self.contract.v3.teammates.create(
            TwilioSendGridContracts3.V3.Teammates.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Teammates.Request.Create(email: email, scopes: scopes, isAdmin: isAdmin)
        )
    }
}
