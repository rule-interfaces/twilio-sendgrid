public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioSendGridContracts3.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Engagementquality: Engagementquality.Interface, Sendable {
        public protocol Interface {
            var scores: TwilioSendGridContracts3.V3.Engagementquality.Scores { get }
            var subusers: TwilioSendGridContracts3.V3.Engagementquality.Subusers { get }
        }
    }
}

extension TwilioSendGridContracts3.V3.Engagementquality: HTTP.Interface {}
