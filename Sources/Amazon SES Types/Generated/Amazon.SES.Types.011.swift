import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VdmOptions: Hashable, Sendable, JSON.Coded {
        @Named("DashboardOptions")
        public var dashboardOptions: Amazon.SES.DashboardOptions?
        @Named("GuardianOptions")
        public var guardianOptions: Amazon.SES.GuardianOptions?

        public init(dashboardOptions: Amazon.SES.DashboardOptions? = nil, guardianOptions: Amazon.SES.GuardianOptions? = nil) {
            self.dashboardOptions = dashboardOptions
            self.guardianOptions = guardianOptions
        }
    }
}
