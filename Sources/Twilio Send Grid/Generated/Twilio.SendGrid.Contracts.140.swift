public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Exports: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var exports: Twilio.SendGrid.Path.V3.Contactdb.Exports { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Exports {
    public func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Exports.Reply.List { try await self.contract.v3.contactdb.exports.list() }

    public func create(
        listIds: [Int64]? = nil,
        segmentIds: [Int64]? = nil,
        notifications: TwilioSendGridContracts2.V3.Contactdb.Exports.Request.Create.Notifications? = nil,
        fileType: TwilioSendGridContracts2.V3.Contactdb.Exports.Request.Create.FileType? = nil,
        maxFileSize: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Exports.Reply.Create {
        try await self.contract.v3.contactdb.exports.create(
            TwilioSendGridContracts2.V3.Contactdb.Exports.Request.Create(listIds: listIds, segmentIds: segmentIds, notifications: notifications, fileType: fileType, maxFileSize: maxFileSize)
        )
    }
}
