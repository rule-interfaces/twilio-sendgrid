import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct CustomField: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let customFieldId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public func customField(_ customFieldId: Int64) -> Twilio.SendGrid.Path.V3.Contactdb.CustomField { .init(contract: contract, customFieldId: customFieldId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.CustomField {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbCustomFieldId2xx {
        try await self.contract.v3.contactdb.customFields.get(customFieldId: self.customFieldId, TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LmcContactdbErrorResponse {
        try await self.contract.v3.contactdb.customFields.delete(customFieldId: self.customFieldId, TwilioSendGridContracts2.V3.Contactdb.CustomFields.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
