import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportDestination: Hashable, Sendable, JSON.Coded {
        @Named("SuppressionListDestination")
        public var suppressionListDestination: Amazon.SES.SuppressionListDestination?
        @Named("ContactListDestination")
        public var contactListDestination: Amazon.SES.ContactListDestination?

        public init(suppressionListDestination: Amazon.SES.SuppressionListDestination? = nil, contactListDestination: Amazon.SES.ContactListDestination? = nil) {
            self.suppressionListDestination = suppressionListDestination
            self.contactListDestination = contactListDestination
        }
    }
}
