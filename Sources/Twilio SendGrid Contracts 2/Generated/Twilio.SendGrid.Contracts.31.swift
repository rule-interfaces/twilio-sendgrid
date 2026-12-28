public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts2.V3.Marketing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            var sendEmail: TwilioSendGridContracts2.V3.Marketing.Test.SendEmail { get }
        }
    }
}

extension TwilioSendGridContracts2.V3.Marketing.Test: HTTP.Interface {}
