public import Amazon_SES_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func listTagsForResource(_ query: AmazonSESContracts.API.V2.Email.Tags.Request.ListTagsForResourceQuery) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTagsForResourceResponse
            func tagResource(_ request: AmazonSESContracts.API.V2.Email.Tags.Request.TagResource) async throws(Amazon.SES.Failure)
            func untagResource(_ query: AmazonSESContracts.API.V2.Email.Tags.Request.UntagResourceQuery) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tags: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tags.ListTagsForResource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/tags"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Tags.Request.ListTagsForResourceQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tags.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tags"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tags.Request.TagResource.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tags.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/tags"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Tags.Request.UntagResourceQuery.self).minimum(1, "TagKeys") { $0.tagKeys.count }
    }
}

extension AmazonSESContracts.API.V2.Email.Tags {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListTagsForResourceQuery: Hashable, Sendable, Form.Coded {
        @Named("ResourceArn")
        public var resourceArn: String

        public init(resourceArn: String) {
            self.resourceArn = resourceArn
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]

        public init(resourceArn: String, tags: [Amazon.SES.Tag]) {
            self.resourceArn = resourceArn
            self.tags = tags
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UntagResourceQuery: Hashable, Sendable, Form.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(resourceArn: String, tagKeys: [String]) {
            self.resourceArn = resourceArn
            self.tagKeys = tagKeys
        }
    }
}
