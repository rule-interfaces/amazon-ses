public import Amazon_SES

extension Amazon.SES.API {
    public enum Laws {}
}

extension Amazon.SES.API.Laws {
    public static func reads(_ call: Amazon.SES.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SES.API.router)
    }
}
