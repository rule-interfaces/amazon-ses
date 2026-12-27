public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct PricingAttributes: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var pricingAttributes: Amazon.SES.Path.V2.Email.Account.PricingAttributes { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.PricingAttributes {
    public func putAccountPricingAttributes(plan: AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.Plan) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.pricingAttributes.putAccountPricingAttributes(
            AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes(plan: plan)
        )
    }
}
