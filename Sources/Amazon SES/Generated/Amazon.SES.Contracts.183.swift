public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ContactList: Sendable {
        package let contract: AmazonSESContracts.API
        package let contactListName: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func contactList(_ contactListName: String) -> Amazon.SES.Path.V2.Email.ContactList { .init(contract: contract, contactListName: contactListName) }
}

extension Amazon.SES.Path.V2.Email.ContactList {
    public func getContactList() async throws(Amazon.SES.Failure) -> Amazon.SES.GetContactListResponse {
        try await self.contract.v2.email.contactLists.getContactList(contactListName: self.contactListName)
    }

    public func updateContactList(
        topics: [Amazon.SES.Topic]? = nil,
        description: String? = nil,
        attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.AttributesSchema]? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.contactLists.updateContactList(
            contactListName: self.contactListName,
            AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList(topics: topics, description: description, attributesSchema: attributesSchema)
        )
    }

    public func deleteContactList() async throws(Amazon.SES.Failure) { try await self.contract.v2.email.contactLists.deleteContactList(contactListName: self.contactListName) }
}
