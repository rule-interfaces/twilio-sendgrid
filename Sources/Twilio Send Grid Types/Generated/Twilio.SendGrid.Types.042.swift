public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullSegment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var contactsCount: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var sampleUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var contactsSample: [Twilio.SendGrid.ContactResponse]
        public var queryDsl: String
        public var parentListId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var nextSampleUpdate: String?
        public var queryJson: JSON?
        public var parentListIds: [String]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            contactsCount: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            sampleUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            contactsSample: [Twilio.SendGrid.ContactResponse],
            queryDsl: String,
            parentListId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            nextSampleUpdate: String? = nil,
            queryJson: JSON? = nil,
            parentListIds: [String]? = nil
        ) {
            self.id = id
            self.contactsCount = contactsCount
            self.createdAt = createdAt
            self.name = name
            self.sampleUpdatedAt = sampleUpdatedAt
            self.updatedAt = updatedAt
            self.contactsSample = contactsSample
            self.queryDsl = queryDsl
            self.parentListId = parentListId
            self.nextSampleUpdate = nextSampleUpdate
            self.queryJson = queryJson
            self.parentListIds = parentListIds
        }
    }
}
