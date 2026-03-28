package com.danpss.servlet;

public class RecommendationEngine {

    public static boolean isRecommended(String department, int graduationYear, String skills, double cgpa, String jobTitle, String jobDescription) {

        department = department == null ? "" : department.toLowerCase();
        skills = skills == null ? "" : skills.toLowerCase();
        jobTitle = jobTitle == null ? "" : jobTitle.toLowerCase();
        jobDescription = jobDescription == null ? "" : jobDescription.toLowerCase();

        boolean departmentMatch = false;
        boolean skillMatch = false;
        boolean yearEligible = false;
        boolean cgpaEligible = false;

        if (department.contains("cse") || department.contains("it")) {
            if (jobTitle.contains("developer") || jobTitle.contains("software") || jobTitle.contains("web")
                    || jobTitle.contains("engineer")
                    || jobDescription.contains("java") || jobDescription.contains("sql")
                    || jobDescription.contains("html") || jobDescription.contains("css")
                    || jobDescription.contains("javascript")) {
                departmentMatch = true;
            }
        }

        if (department.contains("ece")) {
            if (jobTitle.contains("embedded") || jobTitle.contains("electronics")
                    || jobTitle.contains("vlsi") || jobTitle.contains("engineer")) {
                departmentMatch = true;
            }
        }

        if (department.contains("mba")) {
            if (jobTitle.contains("marketing") || jobTitle.contains("hr")
                    || jobTitle.contains("manager") || jobTitle.contains("business")) {
                departmentMatch = true;
            }
        }

        if (skills.contains("java") && (jobTitle.contains("java") || jobDescription.contains("java"))) {
            skillMatch = true;
        }

        if (skills.contains("sql") && (jobTitle.contains("sql") || jobDescription.contains("sql")
                || jobDescription.contains("database"))) {
            skillMatch = true;
        }

        if ((skills.contains("html") || skills.contains("css") || skills.contains("javascript"))
                && (jobTitle.contains("web") || jobTitle.contains("frontend")
                || jobTitle.contains("full stack") || jobDescription.contains("html")
                || jobDescription.contains("css") || jobDescription.contains("javascript"))) {
            skillMatch = true;
        }

        if (graduationYear >= 2023) {
            yearEligible = true;
        }

        if (cgpa >= 7.0) {
            cgpaEligible = true;
        }

        return yearEligible && cgpaEligible && (departmentMatch || skillMatch);
    }
}