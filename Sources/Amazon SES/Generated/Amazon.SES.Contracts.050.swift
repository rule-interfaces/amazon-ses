public import Amazon_SES_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Suppression {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            func getSuppressedDestination(
                emailAddress: String,
                _ query: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.GetSuppressedDestinationQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.GetSuppressedDestinationResponse
            func deleteSuppressedDestination(
                emailAddress: String,
                _ query: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.DeleteSuppressedDestinationQuery
            ) async throws(Amazon.SES.Failure)
            func listSuppressedDestinations(
                _ query: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListSuppressedDestinationsResponse
            func putSuppressedDestination(_ request: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.GetSuppressedDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/suppression/addresses"
        \.emailAddress
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.GetSuppressedDestinationQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.DeleteSuppressedDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/suppression/addresses"
        \.emailAddress
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.DeleteSuppressedDestinationQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.ListSuppressedDestinations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/suppression/addresses"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.PutSuppressedDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/suppression/addresses"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetSuppressedDestinationQuery: Hashable, Sendable, Form.Coded {
        @Named("TenantName")
        public var tenantName: String?

        public init(tenantName: String? = nil) {
            self.tenantName = tenantName
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteSuppressedDestinationQuery: Hashable, Sendable, Form.Coded {
        @Named("TenantName")
        public var tenantName: String?

        public init(tenantName: String? = nil) {
            self.tenantName = tenantName
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListSuppressedDestinationsQuery: Hashable, Sendable, Form.Coded {
        @Named("TenantName")
        public var tenantName: String?
        @Named("Reason")
        public var reason: [AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.Reason]?
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(
            tenantName: String? = nil,
            reason: [AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.Reason]? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            nextToken: String? = nil,
            pageSize: Int32? = nil
        ) {
            self.tenantName = tenantName
            self.reason = reason
            self.startDate = startDate
            self.endDate = endDate
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutSuppressedDestination: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String
        @Named("Reason")
        public var reason: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.Reason
        @Named("TenantName")
        public var tenantName: String?

        public init(emailAddress: String, reason: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.Reason, tenantName: String? = nil) {
            self.emailAddress = emailAddress
            self.reason = reason
            self.tenantName = tenantName
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.Reason {
    public var description: String { rawValue }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery {
    public enum Reason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bounce = "BOUNCE"
        case complaint = "COMPLAINT"
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOUNCE": .bounce
            case "COMPLAINT": .complaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounce: "BOUNCE"
        case .complaint: "COMPLAINT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
