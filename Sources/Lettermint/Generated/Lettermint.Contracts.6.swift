public import Lettermint_Types

extension Lettermint.Path {
    public struct Send: Sendable {
        package let contract: LettermintContracts.API
    }
}

extension Lettermint.Path {
    public var send: Lettermint.Path.Send { .init(contract: contract) }
}

extension Lettermint.Path.Send {
    public func create(
        from: String,
        to: [String],
        subject: String,
        route: String? = nil,
        cc: [String]? = nil,
        bcc: [String]? = nil,
        replyTo: [String]? = nil,
        scheduledAt: String? = nil,
        sandboxResult: LettermintContracts.API.Send.Request.Create.SandboxResult? = nil,
        headers: [String: String]? = nil,
        metadata: [String: String]? = nil,
        tag: String? = nil,
        tags: [Lettermint.MessageTagInput]? = nil,
        settings: LettermintContracts.API.Send.Request.Create.Settings? = nil,
        html: String? = nil,
        text: String? = nil,
        attachments: [Lettermint.MessageAttachmentInput]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Lettermint.Failure) -> LettermintContracts.API.Send.Reply.Create {
        try await self.contract.send.create(
            LettermintContracts.API.Send.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            LettermintContracts.API.Send.Request.Create(
                from: from,
                to: to,
                subject: subject,
                route: route,
                cc: cc,
                bcc: bcc,
                replyTo: replyTo,
                scheduledAt: scheduledAt,
                sandboxResult: sandboxResult,
                headers: headers,
                metadata: metadata,
                tag: tag,
                tags: tags,
                settings: settings,
                html: html,
                text: text,
                attachments: attachments
            )
        )
    }
}
