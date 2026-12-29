public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccessSettings: AccessSettings.Interface, Sendable {
        public protocol Interface {
            var activity: TwilioSendGridContracts2.V3.AccessSettings.Activity { get }
            var whitelist: TwilioSendGridContracts2.V3.AccessSettings.Whitelist { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.AccessSettings: HTTP.Interface {}
