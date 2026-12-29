public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Suppression: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var suppression: Twilio.SendGrid.Path.V3.Suppression { .init(contract: contract) }
}
