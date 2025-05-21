package model;

public interface ReportGenerator {
    String generateReportContent();
    void saveReport(String filename);
}
