public import IETF_RFC_9110

extension Twilio.SendGrid.Access {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, field: String?, reason: String?)
        case unreachable
        case unreadable
    }
}
