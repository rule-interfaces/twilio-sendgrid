public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment2xx: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var queryDsl: String
        public var contactsCount: Int64
        public var contactsSample: [Twilio.SendGrid.ContactResponse]
        public var createdAt: String
        public var updatedAt: String
        public var sampleUpdatedAt: String
        public var nextSampleUpdate: String
        public var parentListIds: [String]
        public var queryVersion: String
        public var status: Twilio.SendGrid.SegmentStatusResponse
        public var refreshesUsed: Int64?
        public var maxRefreshes: Int64?
        public var lastRefreshedAt: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            queryDsl: String,
            contactsCount: Int64,
            contactsSample: [Twilio.SendGrid.ContactResponse],
            createdAt: String,
            updatedAt: String,
            sampleUpdatedAt: String,
            nextSampleUpdate: String,
            parentListIds: [String],
            queryVersion: String,
            status: Twilio.SendGrid.SegmentStatusResponse,
            refreshesUsed: Int64? = nil,
            maxRefreshes: Int64? = nil,
            lastRefreshedAt: String? = nil
        ) {
            self.id = id
            self.name = name
            self.queryDsl = queryDsl
            self.contactsCount = contactsCount
            self.contactsSample = contactsSample
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sampleUpdatedAt = sampleUpdatedAt
            self.nextSampleUpdate = nextSampleUpdate
            self.parentListIds = parentListIds
            self.queryVersion = queryVersion
            self.status = status
            self.refreshesUsed = refreshesUsed
            self.maxRefreshes = maxRefreshes
            self.lastRefreshedAt = lastRefreshedAt
        }
    }
}
