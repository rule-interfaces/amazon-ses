public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ContactList {
    public struct EmailAddress: Sendable {
        package let contract: AmazonSESContracts.API
        package let contactListName: String
        package let emailAddress: String
    }
}

extension Amazon.SES.Path.V2.Email.ContactList {
    public func emailAddress(_ emailAddress: String) -> Amazon.SES.Path.V2.Email.ContactList.EmailAddress { .init(contract: contract, contactListName: contactListName, emailAddress: emailAddress) }
}

extension Amazon.SES.Path.V2.Email.ContactList.EmailAddress {
    public func getContact() async throws(Amazon.SES.Failure) -> Amazon.SES.GetContactResponse {
        try await self.contract.v2.email.contactLists.contacts.getContact(contactListName: self.contactListName, emailAddress: self.emailAddress)
    }

    public func updateContact(
        topicPreferences: [Amazon.SES.TopicPreference]? = nil,
        unsubscribeAll: Bool? = nil,
        attributesData: String? = nil,
        defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.DefaultSubscriptionStatus? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.contactLists.contacts.updateContact(
            contactListName: self.contactListName,
            emailAddress: self.emailAddress,
            AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact(
                topicPreferences: topicPreferences,
                unsubscribeAll: unsubscribeAll,
                attributesData: attributesData,
                defaultSubscriptionStatus: defaultSubscriptionStatus
            )
        )
    }

    public func deleteContact() async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.contactLists.contacts.deleteContact(contactListName: self.contactListName, emailAddress: self.emailAddress)
    }
}
