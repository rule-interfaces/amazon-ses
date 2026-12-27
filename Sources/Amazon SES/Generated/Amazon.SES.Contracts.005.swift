public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Metrics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func batchGetMetricData(_ request: AmazonSESContracts.API.V2.Email.Metrics.Batch.Request.BatchGetMetricData) async throws(Amazon.SES.Failure) -> Amazon.SES.BatchGetMetricDataResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Metrics.Batch: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Metrics.Batch.BatchGetMetricData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/metrics/batch"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Metrics.Batch.Request.BatchGetMetricData.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Metrics.Batch {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Metrics.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetMetricData: Hashable, Sendable, JSON.Coded {
        @Named("Queries")
        public var queries: [Amazon.SES.BatchGetMetricDataQuery]

        public init(queries: [Amazon.SES.BatchGetMetricDataQuery]) {
            self.queries = queries
        }
    }
}
