public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Segments: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var segments: Twilio.SendGrid.Path.V3.Contactdb.Segments { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Segments {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Segments.Reply.List {
        try await self.contract.v3.contactdb.segments.list(TwilioSendGridContracts2.V3.Contactdb.Segments.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.Contactdb.Segments.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbSegmentsId200 {
        try await self.contract.v3.contactdb.segments.create(headers, request)
    }
}
