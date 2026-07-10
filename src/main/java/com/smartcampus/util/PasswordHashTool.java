package com.smartcampus.util;
import org.mindrot.jbcrypt.BCrypt;
/** Small local utility for generating BCrypt hashes for seeded demo users. */
public final class PasswordHashTool {
    private PasswordHashTool() { }
    public static void main(String[] args) {
        if (args.length != 1) throw new IllegalArgumentException("Usage: PasswordHashTool <password>");
        System.out.println(BCrypt.hashpw(args[0], BCrypt.gensalt()));
    }
}
