public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Exports: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public var exports: Twilio.SendGrid.Path.V3.Marketing.Contacts.Exports { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Exports {
    public func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.List { try await self.contract.v3.marketing.contacts.exports.list() }

    public func create(
        listIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        segmentIds: [String]? = nil,
        notifications: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.Notifications? = nil,
        fileType: TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create.FileType? = nil,
        maxFileSize: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Reply.Create {
        try await self.contract.v3.marketing.contacts.exports.create(
            TwilioSendGridContracts2.V3.Marketing.Contacts.Exports.Request.Create(listIds: listIds, segmentIds: segmentIds, notifications: notifications, fileType: fileType, maxFileSize: maxFileSize)
        )
    }
}
