public import Twilio_Send_Grid_Types

extension Twilio.SendGrid {
    public struct Path: Sendable {
        package let contract: TwilioSendGridContracts.API

        public init(_ api: TwilioSendGridContracts.API) { contract = api }
    }
}

extension Twilio.SendGrid.Path {
    public struct V3: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path {
    public var v3: Twilio.SendGrid.Path.V3 { .init(contract: contract) }
}
