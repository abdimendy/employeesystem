package com.employee.util;

/**
 * Basic input sanitization for XSS prevention in JSP output.
 */
public final class InputUtil {

    private InputUtil() {
    }

    public static String escapeHtml(String input) {
        if (input == null) return "";
        return input.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }

    public static String sanitize(String input) {
        if (input == null) return "";
        return input.trim();
    }
}
