import WebKit
import XCTest
@testable import NativeMail

final class ReaderLinkTests: XCTestCase {
    func testSubject() {
        let title = "您的邮箱密码将在6天内到期，请抓紧时间修改密码"
        let encoded = Data(title.utf8).base64EncodedString()
        XCTAssertEqual(MIME.decodeSubject("=?ISO-8859-1?B?\(encoded)?="), title)
        XCTAssertEqual(MIME.decodeSubject(title), title)
        XCTAssertEqual(MIME.decodeSubject("Résumé été"), "Résumé été")
    }

    func testPlainURL() {
        let text = ReaderLinks.linked("邮箱https://mail.example.com，详情")
        XCTAssertEqual(text.runs.compactMap { $0.link?.absoluteString }, ["https://mail.example.com"])
    }

    @MainActor
    func testHTMLURL() async throws {
        let coordinator = SafeHTML.Coordinator()
        let web = coordinator.makeWebView()
        let html = "邮箱https://mail.example.com/?a=1&amp;b=2。<a href='https://example.org'>https://example.net</a>"
        coordinator.load(MailHTML(html: html, images: []), into: web, allowRemote: false)
        for _ in 0..<100 {
            try await Task.sleep(for: .milliseconds(50))
            if let links = try? await web.evaluateJavaScript("Array.from(document.links, a => a.href)",
                in: nil, contentWorld: .defaultClient) as? [String], !links.isEmpty {
                XCTAssertEqual(links, ["https://mail.example.com/?a=1&b=2", "https://example.org/"])
                return
            }
        }
        XCTFail("Reader did not render links")
    }
}
