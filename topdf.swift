// Turns resume.html into a one-page A4 PDF with macOS's built-in web engine.
// Run through build.sh.
import WebKit

let A4 = CGRect(x: 0, y: 0, width: 595.28, height: 841.89)

func fail(_ message: String) -> Never {
    FileHandle.standardError.write((message + "\n").data(using: .utf8)!)
    exit(1)
}

final class Builder: NSObject, WKNavigationDelegate {
    let output: URL
    init(output: URL) { self.output = output }

    func webView(_ view: WKWebView, didFinish _: WKNavigation!) {
        let js = "await document.fonts.ready; return [document.body.getBoundingClientRect().height, [...document.fonts].filter(f => f.status != 'loaded').length]"
        view.callAsyncJavaScript(js, arguments: [:], in: nil, in: .page) { result in
            guard case .success(let value) = result, let info = value as? [Double] else { fail("Could not read the page.") }
            let limit = 297.0 / 25.4 * 96 // A4 height in CSS pixels
            if info[1] > 0 { fail("Some fonts did not load. PDF not saved.") }
            if info[0] > limit + 0.5 { fail("Too long for one page by \(Int(info[0] - limit))px. PDF not saved.") }
            let config = WKPDFConfiguration()
            config.rect = A4
            view.createPDF(configuration: config) { pdf in
                guard case .success(let data) = pdf else { fail("Could not create the PDF.") }
                do { try data.write(to: self.output) } catch { fail("\(error)") }
                print("Saved \(self.output.path)")
                exit(0)
            }
        }
    }
    func webView(_: WKWebView, didFail _: WKNavigation!, withError e: Error) { fail("\(e)") }
    func webView(_: WKWebView, didFailProvisionalNavigation _: WKNavigation!, withError e: Error) { fail("\(e)") }
}

let args = CommandLine.arguments
let input = URL(fileURLWithPath: args[1])
let builder = Builder(output: URL(fileURLWithPath: args[2]))
_ = NSApplication.shared
let view = WKWebView(frame: A4)
view.mediaType = "print"
view.pageZoom = 0.75 // CSS pixels to PDF points
view.navigationDelegate = builder
view.loadFileURL(input, allowingReadAccessTo: input.deletingLastPathComponent())
DispatchQueue.main.asyncAfter(deadline: .now() + 20) { fail("Timed out.") }
NSApplication.shared.run()
