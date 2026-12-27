public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ContactList {
    public struct Contacts: Sendable {
        package let contract: AmazonSESContracts.API
        package let contactListName: String
    }
}

extension Amazon.SES.Path.V2.Email.ContactList {
    public var contacts: Amazon.SES.Path.V2.Email.ContactList.Contacts { .init(contract: contract, contactListName: contactListName) }
}

extension Amazon.SES.Path.V2.Email.ContactList.Contacts {
    public func createContact(
        emailAddress: String,
        topicPreferences: [Amazon.SES.TopicPreference]? = nil,
        unsubscribeAll: Bool? = nil,
        attributesData: String? = nil,
        defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.DefaultSubscriptionStatus? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.contactLists.contacts.createContact(
            contactListName: self.contactListName,
            AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact(
                emailAddress: emailAddress,
                topicPreferences: topicPreferences,
                unsubscribeAll: unsubscribeAll,
                attributesData: attributesData,
                defaultSubscriptionStatus: defaultSubscriptionStatus
            )
        )
    }
}
