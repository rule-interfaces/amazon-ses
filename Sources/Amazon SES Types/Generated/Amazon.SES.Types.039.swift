import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDomainStatisticsReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("OverallVolume")
        public var overallVolume: Amazon.SES.OverallVolume
        @Named("DailyVolumes")
        public var dailyVolumes: [Amazon.SES.DailyVolume]

        public init(overallVolume: Amazon.SES.OverallVolume, dailyVolumes: [Amazon.SES.DailyVolume]) {
            self.overallVolume = overallVolume
            self.dailyVolumes = dailyVolumes
        }
    }
}
