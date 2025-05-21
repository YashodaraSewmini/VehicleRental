package service;

import model.ReportGenerator;

public class ReportService {
    public void generateAndSaveReport(ReportGenerator generator, String filename) {
        String content = generator.generateReportContent();
        generator.saveReport(filename);
        // Additional logic for report management
    }
}
