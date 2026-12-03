package com.kmapps.hms.common.utility;

import java.util.Arrays;
import java.util.List;

public class CommonUtility {
    public static String stringNullCheck(String str) {
        return str == null || str.trim().isEmpty() ? null : str.trim();
    }

    public static List<String> stringListNullCheck(String strList) {
        if (strList == null || strList.trim().isEmpty()) {
            return null;
        }
        List<String> list = Arrays.stream(strList.split(","))
                .map(String::trim)
                .toList();

        return list.isEmpty() ? null : list;
    }

}
