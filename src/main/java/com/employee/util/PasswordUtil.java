package com.employee.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

/**
 * Password hashing utility (SHA-256 + salt) — no external JAR required.
 */
public final class PasswordUtil {

    private PasswordUtil() {
    }

    public static String hashPassword(String plain) {
        if (plain == null) return "";
        try {
            byte[] salt = new byte[16];
            new SecureRandom().nextBytes(salt);
            byte[] hash = sha256(plain, salt);
            return "sha256:" + Base64.getEncoder().encodeToString(salt) + ":" + Base64.getEncoder().encodeToString(hash);
        } catch (Exception e) {
            return plain;
        }
    }

    public static boolean verifyPassword(String plain, String stored) {
        if (plain == null || stored == null) return false;
        if (!stored.startsWith("sha256:")) {
            return plain.equals(stored);
        }
        try {
            String[] parts = stored.split(":");
            if (parts.length != 3) return false;
            byte[] salt = Base64.getDecoder().decode(parts[1]);
            byte[] expected = Base64.getDecoder().decode(parts[2]);
            byte[] actual = sha256(plain, salt);
            if (expected.length != actual.length) return false;
            int diff = 0;
            for (int i = 0; i < expected.length; i++) {
                diff |= expected[i] ^ actual[i];
            }
            return diff == 0;
        } catch (Exception e) {
            return false;
        }
    }

    public static boolean isHashed(String stored) {
        return stored != null && stored.startsWith("sha256:");
    }

    private static byte[] sha256(String plain, byte[] salt) throws NoSuchAlgorithmException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        md.update(salt);
        return md.digest(plain.getBytes());
    }
}
