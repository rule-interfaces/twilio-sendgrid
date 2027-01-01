public import JSON
public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Recipients: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var recipients: Twilio.SendGrid.Path.V3.Contactdb.Recipients { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public func list(page: Int64? = nil, pageSize: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Reply.List {
        try await self.contract.v3.contactdb.recipients.list(
            TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListQuery(page: page, pageSize: pageSize),
            TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateHeaders,
        _ request: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.CreateBody]
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientResponse201 {
        try await self.contract.v3.contactdb.recipients.create(headers, request)
    }

    public func update(
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateHeaders,
        _ request: [TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.UpdateBody]
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipientResponse201 {
        try await self.contract.v3.contactdb.recipients.update(headers, request)
    }

    public func delete(_ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteHeaders, _ request: [String]) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.contactdb.recipients.delete(headers, request)
    }
}
