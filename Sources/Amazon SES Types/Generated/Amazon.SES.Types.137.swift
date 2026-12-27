import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DkimAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SigningEnabled")
        public var signingEnabled: Bool?
        @Named("Status")
        public var status: Amazon.SES.DkimAttributes.Status?
        @Named("Tokens")
        public var tokens: [String]?
        @Named("SigningHostedZone")
        public var signingHostedZone: String?
        @Named("SigningAttributesOrigin")
        public var signingAttributesOrigin: Amazon.SES.DkimAttributes.SigningAttributesOrigin?
        @Named("NextSigningKeyLength")
        public var nextSigningKeyLength: Amazon.SES.DkimAttributes.NextSigningKeyLength?
        @Named("CurrentSigningKeyLength")
        public var currentSigningKeyLength: Amazon.SES.DkimAttributes.CurrentSigningKeyLength?
        @Named("LastKeyGenerationTimestamp")
        public var lastKeyGenerationTimestamp: Double?

        public init(
            signingEnabled: Bool? = nil,
            status: Amazon.SES.DkimAttributes.Status? = nil,
            tokens: [String]? = nil,
            signingHostedZone: String? = nil,
            signingAttributesOrigin: Amazon.SES.DkimAttributes.SigningAttributesOrigin? = nil,
            nextSigningKeyLength: Amazon.SES.DkimAttributes.NextSigningKeyLength? = nil,
            currentSigningKeyLength: Amazon.SES.DkimAttributes.CurrentSigningKeyLength? = nil,
            lastKeyGenerationTimestamp: Double? = nil
        ) {
            self.signingEnabled = signingEnabled
            self.status = status
            self.tokens = tokens
            self.signingHostedZone = signingHostedZone
            self.signingAttributesOrigin = signingAttributesOrigin
            self.nextSigningKeyLength = nextSigningKeyLength
            self.currentSigningKeyLength = currentSigningKeyLength
            self.lastKeyGenerationTimestamp = lastKeyGenerationTimestamp
        }
    }
}

extension Amazon.SES.DkimAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUCCESS": .success
            case "FAILED": .failed
            case "TEMPORARY_FAILURE": .temporaryFailure
            case "NOT_STARTED": .notStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .temporaryFailure: "TEMPORARY_FAILURE"
        case .notStarted: "NOT_STARTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DkimAttributes.SigningAttributesOrigin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_SES": .awsSes
            case "EXTERNAL": .external
            case "AWS_SES_AF_SOUTH_1": .awsSesAfSouth1
            case "AWS_SES_EU_NORTH_1": .awsSesEuNorth1
            case "AWS_SES_AP_SOUTH_1": .awsSesApSouth1
            case "AWS_SES_EU_WEST_3": .awsSesEuWest3
            case "AWS_SES_EU_WEST_2": .awsSesEuWest2
            case "AWS_SES_EU_SOUTH_1": .awsSesEuSouth1
            case "AWS_SES_EU_WEST_1": .awsSesEuWest1
            case "AWS_SES_AP_NORTHEAST_3": .awsSesApNortheast3
            case "AWS_SES_AP_NORTHEAST_2": .awsSesApNortheast2
            case "AWS_SES_ME_SOUTH_1": .awsSesMeSouth1
            case "AWS_SES_AP_NORTHEAST_1": .awsSesApNortheast1
            case "AWS_SES_IL_CENTRAL_1": .awsSesIlCentral1
            case "AWS_SES_SA_EAST_1": .awsSesSaEast1
            case "AWS_SES_CA_CENTRAL_1": .awsSesCaCentral1
            case "AWS_SES_AP_SOUTHEAST_1": .awsSesApSoutheast1
            case "AWS_SES_AP_SOUTHEAST_2": .awsSesApSoutheast2
            case "AWS_SES_AP_SOUTHEAST_3": .awsSesApSoutheast3
            case "AWS_SES_EU_CENTRAL_1": .awsSesEuCentral1
            case "AWS_SES_US_EAST_1": .awsSesUsEast1
            case "AWS_SES_US_EAST_2": .awsSesUsEast2
            case "AWS_SES_US_WEST_1": .awsSesUsWest1
            case "AWS_SES_US_WEST_2": .awsSesUsWest2
            case "AWS_SES_ME_CENTRAL_1": .awsSesMeCentral1
            case "AWS_SES_AP_SOUTH_2": .awsSesApSouth2
            case "AWS_SES_EU_CENTRAL_2": .awsSesEuCentral2
            case "AWS_SES_AP_SOUTHEAST_5": .awsSesApSoutheast5
            case "AWS_SES_CA_WEST_1": .awsSesCaWest1
            case "AWS_SES_US_GOV_EAST_1": .awsSesUsGovEast1
            case "AWS_SES_US_GOV_WEST_1": .awsSesUsGovWest1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsSes: "AWS_SES"
        case .external: "EXTERNAL"
        case .awsSesAfSouth1: "AWS_SES_AF_SOUTH_1"
        case .awsSesEuNorth1: "AWS_SES_EU_NORTH_1"
        case .awsSesApSouth1: "AWS_SES_AP_SOUTH_1"
        case .awsSesEuWest3: "AWS_SES_EU_WEST_3"
        case .awsSesEuWest2: "AWS_SES_EU_WEST_2"
        case .awsSesEuSouth1: "AWS_SES_EU_SOUTH_1"
        case .awsSesEuWest1: "AWS_SES_EU_WEST_1"
        case .awsSesApNortheast3: "AWS_SES_AP_NORTHEAST_3"
        case .awsSesApNortheast2: "AWS_SES_AP_NORTHEAST_2"
        case .awsSesMeSouth1: "AWS_SES_ME_SOUTH_1"
        case .awsSesApNortheast1: "AWS_SES_AP_NORTHEAST_1"
        case .awsSesIlCentral1: "AWS_SES_IL_CENTRAL_1"
        case .awsSesSaEast1: "AWS_SES_SA_EAST_1"
        case .awsSesCaCentral1: "AWS_SES_CA_CENTRAL_1"
        case .awsSesApSoutheast1: "AWS_SES_AP_SOUTHEAST_1"
        case .awsSesApSoutheast2: "AWS_SES_AP_SOUTHEAST_2"
        case .awsSesApSoutheast3: "AWS_SES_AP_SOUTHEAST_3"
        case .awsSesEuCentral1: "AWS_SES_EU_CENTRAL_1"
        case .awsSesUsEast1: "AWS_SES_US_EAST_1"
        case .awsSesUsEast2: "AWS_SES_US_EAST_2"
        case .awsSesUsWest1: "AWS_SES_US_WEST_1"
        case .awsSesUsWest2: "AWS_SES_US_WEST_2"
        case .awsSesMeCentral1: "AWS_SES_ME_CENTRAL_1"
        case .awsSesApSouth2: "AWS_SES_AP_SOUTH_2"
        case .awsSesEuCentral2: "AWS_SES_EU_CENTRAL_2"
        case .awsSesApSoutheast5: "AWS_SES_AP_SOUTHEAST_5"
        case .awsSesCaWest1: "AWS_SES_CA_WEST_1"
        case .awsSesUsGovEast1: "AWS_SES_US_GOV_EAST_1"
        case .awsSesUsGovWest1: "AWS_SES_US_GOV_WEST_1"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DkimAttributes.NextSigningKeyLength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_1024_BIT": .rsa1024Bit
            case "RSA_2048_BIT": .rsa2048Bit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa1024Bit: "RSA_1024_BIT"
        case .rsa2048Bit: "RSA_2048_BIT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DkimAttributes.CurrentSigningKeyLength {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RSA_1024_BIT": .rsa1024Bit
            case "RSA_2048_BIT": .rsa2048Bit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa1024Bit: "RSA_1024_BIT"
        case .rsa2048Bit: "RSA_2048_BIT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DkimAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
    }
}

extension Amazon.SES.DkimAttributes {
    public enum SigningAttributesOrigin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsSes
        case external
        case awsSesAfSouth1
        case awsSesEuNorth1
        case awsSesApSouth1
        case awsSesEuWest3
        case awsSesEuWest2
        case awsSesEuSouth1
        case awsSesEuWest1
        case awsSesApNortheast3
        case awsSesApNortheast2
        case awsSesMeSouth1
        case awsSesApNortheast1
        case awsSesIlCentral1
        case awsSesSaEast1
        case awsSesCaCentral1
        case awsSesApSoutheast1
        case awsSesApSoutheast2
        case awsSesApSoutheast3
        case awsSesEuCentral1
        case awsSesUsEast1
        case awsSesUsEast2
        case awsSesUsWest1
        case awsSesUsWest2
        case awsSesMeCentral1
        case awsSesApSouth2
        case awsSesEuCentral2
        case awsSesApSoutheast5
        case awsSesCaWest1
        case awsSesUsGovEast1
        case awsSesUsGovWest1
        case other(String)
    }
}

extension Amazon.SES.DkimAttributes {
    public enum NextSigningKeyLength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa1024Bit
        case rsa2048Bit
        case other(String)
    }
}

extension Amazon.SES.DkimAttributes {
    public enum CurrentSigningKeyLength: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa1024Bit
        case rsa2048Bit
        case other(String)
    }
}
