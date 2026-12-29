public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Clients: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var clients: Twilio.SendGrid.Path.V3.Clients { .init(contract: contract) }
}
