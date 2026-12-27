public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func createEmailIdentityPolicy(
                emailIdentity: String,
                policyName: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.Policies.Request.CreateEmailIdentityPolicy
            ) async throws(Amazon.SES.Failure)
            func updateEmailIdentityPolicy(
                emailIdentity: String,
                policyName: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.Policies.Request.UpdateEmailIdentityPolicy
            ) async throws(Amazon.SES.Failure)
            func deleteEmailIdentityPolicy(emailIdentity: String, policyName: String) async throws(Amazon.SES.Failure)
            func getEmailIdentityPolicies(emailIdentity: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailIdentityPoliciesResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.CreateEmailIdentityPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identities"
        \.emailIdentity
        "policies"
        \.policyName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Policies.Request.CreateEmailIdentityPolicy.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.UpdateEmailIdentityPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/identities"
        \.emailIdentity
        "policies"
        \.policyName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Policies.Request.UpdateEmailIdentityPolicy.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.DeleteEmailIdentityPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/identities"
        \.emailIdentity
        "policies"
        \.policyName
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.GetEmailIdentityPolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/identities"
        \.emailIdentity
        "policies"
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmailIdentityPolicy: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String

        public init(policy: String) {
            self.policy = policy
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailIdentityPolicy: Hashable, Sendable, JSON.Coded {
        @Named("Policy")
        public var policy: String

        public init(policy: String) {
            self.policy = policy
        }
    }
}
