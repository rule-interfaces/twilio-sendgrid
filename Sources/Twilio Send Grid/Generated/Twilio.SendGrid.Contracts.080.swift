public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2 {
    public struct Refresh: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Segments.V2 {
    public var refresh: Twilio.SendGrid.Path.V3.Marketing.Segments.V2.Refresh { .init(contract: contract) }
}
