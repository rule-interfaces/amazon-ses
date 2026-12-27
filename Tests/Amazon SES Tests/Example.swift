import Byte
import File_System
import HTTP
import HTTP_Router
import IETF_RFC_9110
import JSON
import Testing

struct Example: Sendable, CustomStringConvertible {
    let operation: String
    let title: String
    let method: String
    let path: String
    let body: String?
    let output: JSON?

    var description: String { "\(operation): \(title)" }
}

extension Example {
    static func all() throws -> [Self] {
        let folder = #filePath.split(separator: "/", omittingEmptySubsequences: false).dropLast(2).joined(separator: "/")
        let content = try File(File.Path("\(folder)/Fixtures/smithy.json")).read.bytes()
        let model = try JSON.coder.parse(content.span)
        var examples: [Self] = []
        for (name, shape) in model["shapes"].object ?? [] {
            let http = shape["traits"]["smithy.api#http"]
            let input = shape["input"]["target"].value.string ?? ""
            for example in shape["traits"]["smithy.api#examples"].array ?? [] {
                var path = http["uri"].value.string ?? ""
                var members: [(String, JSON)] = []
                for (member, value) in example["input"].object ?? [] {
                    if model["shapes"][input]["members"][member]["traits"]["smithy.api#httpLabel"].isNull {
                        members.append((member, value))
                    } else {
                        path = path.replacing("{\(member)}", with: value.value.string ?? "")
                    }
                }
                examples.append(
                    Self(
                        operation: String(name.split(separator: "#").last ?? ""),
                        title: example["title"].value.string ?? "",
                        method: http["method"].value.string ?? "",
                        path: path,
                        body: members.isEmpty ? nil : try Self.sent(JSON.object(members)),
                        output: example["output"].isNull ? Optional<JSON>.none : example["output"]
                    )
                )
            }
        }
        return examples
    }

    static func sent(_ input: JSON) throws -> String {
        var content: [UInt8] = []
        try JSON.coder.serialize(input, into: &content)
        return String(decoding: content, as: UTF8.self)
            .replacing("\"2023-07-01T00:00:00Z\"", with: "1688169600")
            .replacing("\"2023-07-02T00:00:00Z\"", with: "1688256000")
    }

    var request: HTTP.Router.Request {
        get throws {
            HTTP.Router.Request(
                method: try #require(HTTP.Method(method)),
                target: try HTTP.Target(path),
                headers: body == nil ? [] : [HTTP.Field(name: .contentType, value: .init(unchecked: "application/json"))],
                content: body.map(bytes)
            )
        }
    }

    static func flat(_ json: JSON, at path: String = "") -> [String] {
        if let object = json.object { return ["\(path){}"] + object.flatMap { flat($0.value, at: "\(path).\($0.key)") } }
        if let array = json.array { return ["\(path)[]"] + array.enumerated().flatMap { flat($0.element, at: "\(path)[\($0.offset)]") } }
        if let text = json.value.string { return ["\(path)=\"\(text)\""] }
        let value = "\(json.value)"
        return ["\(path)=" + (value.hasSuffix(".0") ? String(value.dropLast(2)) : value)]
    }

    static func members(_ content: [Byte]?) throws -> [String] {
        guard let content, !content.isEmpty else { return [] }
        return flat(try JSON.coder.parse(content.span)).sorted()
    }
}
