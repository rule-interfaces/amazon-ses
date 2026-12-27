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
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func listEmailTemplates(_ query: AmazonSESContracts.API.V2.Email.Templates.Request.ListEmailTemplatesQuery) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailTemplatesResponse
            func createEmailTemplate(_ request: AmazonSESContracts.API.V2.Email.Templates.Request.CreateEmailTemplate) async throws(Amazon.SES.Failure)
            func getEmailTemplate(templateName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailTemplateResponse
            func updateEmailTemplate(templateName: String, _ request: AmazonSESContracts.API.V2.Email.Templates.Request.UpdateEmailTemplate) async throws(Amazon.SES.Failure)
            func deleteEmailTemplate(templateName: String) async throws(Amazon.SES.Failure)
            func testRenderEmailTemplate(
                templateName: String,
                _ request: AmazonSESContracts.API.V2.Email.Templates.Request.TestRenderEmailTemplate
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.TestRenderEmailTemplateResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Templates: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Templates.ListEmailTemplates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/templates"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.Templates.Request.ListEmailTemplatesQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.CreateEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/templates"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Templates.Request.CreateEmailTemplate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.GetEmailTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/templates"
        \.templateName
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.UpdateEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/templates"
        \.templateName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Templates.Request.UpdateEmailTemplate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.DeleteEmailTemplate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/templates"
        \.templateName
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.TestRenderEmailTemplate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/templates"
        \.templateName
        "render"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Templates.Request.TestRenderEmailTemplate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Templates {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListEmailTemplatesQuery: Hashable, Sendable, Form.Coded {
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

extension AmazonSESContracts.API.V2.Email.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmailTemplate: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String
        @Named("TemplateContent")
        public var templateContent: Amazon.SES.EmailTemplateContent
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(templateName: String, templateContent: Amazon.SES.EmailTemplateContent, tags: [Amazon.SES.Tag]? = nil) {
            self.templateName = templateName
            self.templateContent = templateContent
            self.tags = tags
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailTemplate: Hashable, Sendable, JSON.Coded {
        @Named("TemplateContent")
        public var templateContent: Amazon.SES.EmailTemplateContent

        public init(templateContent: Amazon.SES.EmailTemplateContent) {
            self.templateContent = templateContent
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRenderEmailTemplate: Hashable, Sendable, JSON.Coded {
        @Named("TemplateData")
        public var templateData: String

        public init(templateData: String) {
            self.templateData = templateData
        }
    }
}
