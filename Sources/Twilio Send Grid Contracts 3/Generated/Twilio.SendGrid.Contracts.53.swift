public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Asm: Asm.Interface, Sendable {
        public protocol Interface {
            var groups: TwilioSendGridContracts3.V3.Asm.Groups { get }
            var suppressions: TwilioSendGridContracts3.V3.Asm.Suppressions { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Asm: HTTP.Interface {}
