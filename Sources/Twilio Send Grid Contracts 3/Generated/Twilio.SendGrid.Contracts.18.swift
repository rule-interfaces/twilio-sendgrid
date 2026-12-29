public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3.Engagementquality {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subusers: Subusers.Interface, Sendable {
        public protocol Interface {
            var scores: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality.Subusers: HTTP.Interface {}
