package com.smartclassassign.smartclassassign.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;

/**
 * Hash SHA-256 simple (suffisant pour projet académique).
 */
public class PasswordUtil {

    public static String sha256(String raw) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(raw.getBytes(StandardCharsets.UTF_8));

            StringBuilder sb = new StringBuilder();
            for (byte b : hash) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static boolean verify(String raw, String hash) {
        return sha256(raw).equals(hash);
    }
}
