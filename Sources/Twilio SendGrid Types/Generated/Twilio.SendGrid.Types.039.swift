public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Twilio.SendGrid {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllSegments200: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var contactsCount: Int64
        public var createdAt: String
        public var updatedAt: String
        public var sampleUpdatedAt: String
        public var nextSampleUpdate: String
        public var parentListIds: [String]
        public var queryVersion: String
        public var status: Twilio.SendGrid.SegmentStatusResponse
        @Named("_metadata")
        public var metadata: Twilio.SendGrid.McSegments20Metadata?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            contactsCount: Int64,
            createdAt: String,
            updatedAt: String,
            sampleUpdatedAt: String,
            nextSampleUpdate: String,
            parentListIds: [String],
            queryVersion: String,
            status: Twilio.SendGrid.SegmentStatusResponse,
            metadata: Twilio.SendGrid.McSegments20Metadata? = nil
        ) {
            self.id = id
            self.name = name
            self.contactsCount = contactsCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sampleUpdatedAt = sampleUpdatedAt
            self.nextSampleUpdate = nextSampleUpdate
            self.parentListIds = parentListIds
            self.queryVersion = queryVersion
            self.status = status
            self.metadata = metadata
        }
    }
}
