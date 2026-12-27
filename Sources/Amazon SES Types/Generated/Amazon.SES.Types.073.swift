import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VdmAttributes: Hashable, Sendable, JSON.Coded {
        @Named("VdmEnabled")
        public var vdmEnabled: Amazon.SES.VdmAttributes.VdmEnabled
        @Named("DashboardAttributes")
        public var dashboardAttributes: Amazon.SES.DashboardAttributes?
        @Named("GuardianAttributes")
        public var guardianAttributes: Amazon.SES.GuardianAttributes?

        public init(vdmEnabled: Amazon.SES.VdmAttributes.VdmEnabled, dashboardAttributes: Amazon.SES.DashboardAttributes? = nil, guardianAttributes: Amazon.SES.GuardianAttributes? = nil) {
            self.vdmEnabled = vdmEnabled
            self.dashboardAttributes = dashboardAttributes
            self.guardianAttributes = guardianAttributes
        }
    }
}

extension Amazon.SES.VdmAttributes.VdmEnabled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.VdmAttributes {
    public enum VdmEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
