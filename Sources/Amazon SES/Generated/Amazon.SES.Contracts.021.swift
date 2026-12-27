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
    public struct CustomVerificationEmailTemplates: CustomVerificationEmailTemplates.Interface, Sendable {
        public protocol Interface {
            func listCustomVerificationEmailTemplates(
                _ query: AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.ListCustomVerificationEmailTemplatesQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListCustomVerificationEmailTemplatesResponse
            func createCustomVerificationEmailTemplate(
                _ request: AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.CreateCustomVerificationEmailTemplate
            ) async throws(Amazon.SES.Failure)
            func getCustomVerificationEmailTemplate(templateName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetCustomVerificationEmailTemplateResponse
            func updateCustomVerificationEmailTemplate(
                templateName: String,
                _ request: AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.UpdateCustomVerificationEmailTemplate
            ) async throws(Amazon.SES.Failure)
            func deleteCustomVerificationEmailTemplate(templateName: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.ListCustomVerificationEmailTemplates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/custom-verification-email-templates"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.ListCustomVerificationEmailTemplatesQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.CreateCustomVerificationEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/custom-verification-email-templates"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.CreateCustomVerificationEmailTemplate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.GetCustomVerificationEmailTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/custom-verification-email-templates"
        \.templateName
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.UpdateCustomVerificationEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/custom-verification-email-templates"
        \.templateName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.UpdateCustomVerificationEmailTemplate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.DeleteCustomVerificationEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/custom-verification-email-templates"
        \.templateName
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListCustomVerificationEmailTemplatesQuery: Hashable, Sendable, Form.Coded {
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

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomVerificationEmailTemplate: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String
        @Named("FromEmailAddress")
        public var fromEmailAddress: String
        @Named("TemplateSubject")
        public var templateSubject: String
        @Named("TemplateContent")
        public var templateContent: String
        @Named("SuccessRedirectionURL")
        public var successRedirectionUrl: String
        @Named("FailureRedirectionURL")
        public var failureRedirectionUrl: String
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(
            templateName: String,
            fromEmailAddress: String,
            templateSubject: String,
            templateContent: String,
            successRedirectionUrl: String,
            failureRedirectionUrl: String,
            tags: [Amazon.SES.Tag]? = nil
        ) {
            self.templateName = templateName
            self.fromEmailAddress = fromEmailAddress
            self.templateSubject = templateSubject
            self.templateContent = templateContent
            self.successRedirectionUrl = successRedirectionUrl
            self.failureRedirectionUrl = failureRedirectionUrl
            self.tags = tags
        }
    }
}

extension AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCustomVerificationEmailTemplate: Hashable, Sendable, JSON.Coded {
        @Named("FromEmailAddress")
        public var fromEmailAddress: String
        @Named("TemplateSubject")
        public var templateSubject: String
        @Named("TemplateContent")
        public var templateContent: String
        @Named("SuccessRedirectionURL")
        public var successRedirectionUrl: String
        @Named("FailureRedirectionURL")
        public var failureRedirectionUrl: String

        public init(fromEmailAddress: String, templateSubject: String, templateContent: String, successRedirectionUrl: String, failureRedirectionUrl: String) {
            self.fromEmailAddress = fromEmailAddress
            self.templateSubject = templateSubject
            self.templateContent = templateContent
            self.successRedirectionUrl = successRedirectionUrl
            self.failureRedirectionUrl = failureRedirectionUrl
        }
    }
}
