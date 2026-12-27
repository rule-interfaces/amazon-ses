public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ImportJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listImportJobs(_ request: AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs) async throws(Amazon.SES.Failure) -> Amazon.SES.ListImportJobsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List.ListImportJobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/import-jobs/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImportJobs: Hashable, Sendable, JSON.Coded {
        @Named("ImportDestinationType")
        public var importDestinationType: AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.ImportDestinationType?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(importDestinationType: AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.ImportDestinationType? = nil, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.importDestinationType = importDestinationType
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.ImportDestinationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUPPRESSION_LIST": .suppressionList
            case "CONTACT_LIST": .contactList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suppressionList: "SUPPRESSION_LIST"
        case .contactList: "CONTACT_LIST"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs {
    public enum ImportDestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suppressionList
        case contactList
        case other(String)
    }
}
