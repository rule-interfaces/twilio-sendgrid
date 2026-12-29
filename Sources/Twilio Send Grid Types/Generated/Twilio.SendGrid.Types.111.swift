public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkTrackingMetadata: Hashable, Sendable, JSON.Coded {
        public var prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var next: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var count: Double?

        public init(
            prev: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            next: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            count: Double? = nil
        ) {
            self.prev = prev
            self.`self` = _self
            self.next = next
            self.count = count
        }
    }
}
