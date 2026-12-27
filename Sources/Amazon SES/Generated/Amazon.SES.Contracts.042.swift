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
    public struct MultiRegionEndpoints: MultiRegionEndpoints.Interface, Sendable {
        public protocol Interface {
            func listMultiRegionEndpoints(
                _ query: AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.ListMultiRegionEndpointsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListMultiRegionEndpointsResponse
            func createMultiRegionEndpoint(
                _ request: AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.CreateMultiRegionEndpoint
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateMultiRegionEndpointResponse
            func getMultiRegionEndpoint(endpointName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetMultiRegionEndpointResponse
            func deleteMultiRegionEndpoint(endpointName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.DeleteMultiRegionEndpointResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.ListMultiRegionEndpoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/multi-region-endpoints"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.ListMultiRegionEndpointsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.CreateMultiRegionEndpoint: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/multi-region-endpoints"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.CreateMultiRegionEndpoint.self)
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.GetMultiRegionEndpoint: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/multi-region-endpoints"
        \.endpointName
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.DeleteMultiRegionEndpoint: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/multi-region-endpoints"
        \.endpointName
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListMultiRegionEndpointsQuery: Hashable, Sendable, Form.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(nextToken: String? = nil, pageSize: Int32? = nil) {
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMultiRegionEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("EndpointName")
        public var endpointName: String
        @Named("Details")
        public var details: Amazon.SES.Details
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(endpointName: String, details: Amazon.SES.Details, tags: [Amazon.SES.Tag]? = nil) {
            self.endpointName = endpointName
            self.details = details
            self.tags = tags
        }
    }
}
