//
//  FilledPDFView.swift
//  liveliverdonor
//
//  Created by Kel Raphael on 12/21/26.
//

import SwiftUI
import PDFKit

// Create PDF view and annotate with saved form data
struct PDFKitView: UIViewRepresentable {
    let pdfDocument: PDFDocument
    
    @State var formData: DonorFormData
    
    init(formData: DonorFormData, showing pdfDoc: PDFDocument) {
        self.formData = formData
        self.pdfDocument = pdfDoc
    }
    
    func makeUIView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.document = pdfDocument
        pdfView.autoScales = true
        fillForm(pdfView: pdfView)
        return pdfView
    }
    
    // Annotate PDF with form values
    func fillForm(pdfView: PDFView) {
        // Add current date
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .short
        makeTextAnnotation(pdfView: pdfView, text: dateFormatter.string(from: Date.now), x: 77, y: 684, height: nil, width: 195, page: 0)
        // todo show bmi
        
        for (_, field) in formData.fields {
            let value = field.value
            if field.options != nil {
                // Circle position associated with selected option (if any)
                if let i = field.options!.firstIndex(of: value) {
                    let position = field.circlePositions![i]
                    if position.page == 1 {
                        makeShapeAnnotation(pdfView: pdfView, x: position.x, y: position.y, width: position.width, page: position.page)
                    }
                }
            } else {
                if let position = field.textPosition {
                    makeTextAnnotation(pdfView: pdfView, text: value, x: position.x, y: position.y, height: position.height, width: position.width!, page: position.page)
                }
                else {
                    print("Error: missing width or position for \(field.label)")
                }
            }
        }
    }
    
    func makeTextAnnotation(pdfView: PDFView, text: String, x: Int, y: Int, height: Int?, width: Int, page: Int) {
        if let page = pdfView.document?.page(at: page) {
            let textAnnotation = PDFAnnotation(bounds: CGRect(x: x, y: y, width: width, height: height ?? 20), forType: .freeText, withProperties: nil)
            textAnnotation.color = UIColor(white: 0, alpha: 0)
            textAnnotation.contents = text
            textAnnotation.font = UIFont.systemFont(ofSize: 12)
            page.addAnnotation(textAnnotation)
        }
    }
    
    // use Position
    func makeShapeAnnotation(pdfView: PDFView, x: Int, y: Int, width: Int?, page: Int) {
        if let page = pdfView.document!.page(at: page) {
            let circle = PDFAnnotation(bounds: CGRect(x: x, y: y, width: width ?? 15, height: 15), forType: .circle, withProperties: nil)
            circle.border = PDFBorder()
            page.addAnnotation(circle)
        }
    }
    
    func updateUIView(_ pdfView: PDFView, context: Context) {
        pdfView.document = pdfDocument
    }
}

struct FilledPDFView: View {
    @State var formData: DonorFormData
    
    let pdfDoc: PDFDocument
    
    init(formData: DonorFormData) {
        self.formData = formData
        let url = Bundle.main.url(forResource: "FormPDF", withExtension: "pdf")!
        pdfDoc = PDFDocument(url: url)!
    }
    
    var body: some View {
        PDFKitView(formData: formData, showing: pdfDoc)
        //            .onAppear(perform: fillForm)
    }
    
}

#Preview {
    FilledPDFView(formData: DonorFormData())
}

