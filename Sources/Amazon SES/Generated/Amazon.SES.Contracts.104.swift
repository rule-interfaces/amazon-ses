public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ContactLists: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var contactLists: Amazon.SES.Path.V2.Email.ContactLists { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ContactLists {
    public func listContactLists(pageSize: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListContactListsResponse {
        try await self.contract.v2.email.contactLists.listContactLists(AmazonSESContracts.API.V2.Email.ContactLists.Request.ListContactListsQuery(pageSize: pageSize, nextToken: nextToken))
    }

    public func createContactList(
        contactListName: String,
        topics: [Amazon.SES.Topic]? = nil,
        description: String? = nil,
        tags: [Amazon.SES.Tag]? = nil,
        attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.AttributesSchema]? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.contactLists.createContactList(
            AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList(
                contactListName: contactListName,
                topics: topics,
                description: description,
                tags: tags,
                attributesSchema: attributesSchema
            )
        )
    }
}
