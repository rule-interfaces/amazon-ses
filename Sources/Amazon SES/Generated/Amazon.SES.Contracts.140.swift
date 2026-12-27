public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct Delivery: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var delivery: Amazon.SES.Path.V2.Email.Account.Delivery { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.Delivery {
    public func putAccountDeliveryAttributes(
        sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.SharedPoolDeliveryMode
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.delivery.putAccountDeliveryAttributes(
            AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes(sharedPoolDeliveryMode: sharedPoolDeliveryMode)
        )
    }
}
