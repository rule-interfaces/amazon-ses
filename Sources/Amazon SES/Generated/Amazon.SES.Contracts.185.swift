public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ContactList.Contacts {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
        package let contactListName: String
    }
}

extension Amazon.SES.Path.V2.Email.ContactList.Contacts {
    public var list: Amazon.SES.Path.V2.Email.ContactList.Contacts.List { .init(contract: contract, contactListName: contactListName) }
}

extension Amazon.SES.Path.V2.Email.ContactList.Contacts.List {
    public func listContacts(
        filter: Amazon.SES.ListContactsFilter? = nil,
        pageSize: Int32? = nil,
        nextToken: String? = nil,
        attributesToGet: [String]? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListContactsResponse {
        try await self.contract.v2.email.contactLists.contacts.list.listContacts(
            contactListName: self.contactListName,
            AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request.ListContacts(filter: filter, pageSize: pageSize, nextToken: nextToken, attributesToGet: attributesToGet)
        )
    }
}
