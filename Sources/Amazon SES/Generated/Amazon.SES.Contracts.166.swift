public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Tags: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var tags: Amazon.SES.Path.V2.Email.Tags { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tags {
    public func listTagsForResource(resourceArn: String) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTagsForResourceResponse {
        try await self.contract.v2.email.tags.listTagsForResource(AmazonSESContracts.API.V2.Email.Tags.Request.ListTagsForResourceQuery(resourceArn: resourceArn))
    }

    public func tagResource(resourceArn: String, tags: [Amazon.SES.Tag]) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tags.tagResource(AmazonSESContracts.API.V2.Email.Tags.Request.TagResource(resourceArn: resourceArn, tags: tags))
    }

    public func untagResource(resourceArn: String, tagKeys: [String]) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tags.untagResource(AmazonSESContracts.API.V2.Email.Tags.Request.UntagResourceQuery(resourceArn: resourceArn, tagKeys: tagKeys))
    }
}
