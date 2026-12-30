import Interface_Test_Support
public import Lettermint

extension Lettermint.API {
    public enum Laws {}
}

extension Lettermint.API.Laws {
    public static func reads(_ call: Lettermint.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Lettermint.API.router)
    }

    public static func answers(_ message: Lettermint.API.Send.Request.Create, as implementation: Lettermint.API) async -> Bool {
        let client = Lettermint.API(sending: Lettermint.API.served(implementation))
        return await Interface::Interface.Laws.alike(implementation, client) { lettermint throws(Lettermint.Failure) in
            _ = try await lettermint.send.create(.init(), message)
        }
    }
}
