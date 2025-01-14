package com.project.financeTracker.utils;

import java.text.DecimalFormat;
import java.util.Random;

public class OtpUtils {
    public static String generateOTP() {
        return new DecimalFormat("000000")
                .format(new Random().nextInt(999999));
    }
}
