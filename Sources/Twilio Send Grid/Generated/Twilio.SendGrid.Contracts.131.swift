public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct CustomFields: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var customFields: Twilio.SendGrid.Path.V3.Contactdb.CustomFields { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.CustomFields {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.CustomFields.Reply.List {
        try await self.contract.v3.contactdb.customFields.list(TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(name: String? = nil, type: String? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbCustomFieldId2xx {
        try await self.contract.v3.contactdb.customFields.create(
            TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.Create(name: name, type: type)
        )
    }
}
