package com.company.crm.util;

//import org.apache.http.client.methods.CloseableHttpResponse;
//import org.apache.http.client.methods.HttpPost;
//import org.apache.http.entity.StringEntity;
//import org.apache.http.impl.client.CloseableHttpClient;
//import org.apache.http.impl.client.HttpClients;
//
//import java.nio.charset.StandardCharsets;
//
//public class SmsApiUtil {
//
//    private static final String AUTH_KEY = "YOUR_MSG91_AUTH_KEY";
//    private static final String SENDER_ID = "CRMAPP";
//    private static final String FLOW_ID  = "YOUR_DLT_TEMPLATE_ID";
//
//    public static boolean sendSms(String mobile, String message) {
//
//        try (CloseableHttpClient client = HttpClients.createDefault()) {
//
//            HttpPost post =
//                new HttpPost("https://api.msg91.com/api/v5/flow/");
//
//            post.setHeader("authkey", AUTH_KEY);
//            post.setHeader("Content-Type", "application/json");
//
//            String jsonPayload =
//                "{"
//              + "\"flow_id\":\"" + FLOW_ID + "\","
//              + "\"sender\":\"" + SENDER_ID + "\","
//              + "\"recipients\":[{"
//              + "\"mobiles\":\"91" + mobile + "\","
//              + "\"VAR1\":\"" + message + "\""
//              + "}]"
//              + "}";
//
//            StringEntity entity =
//                new StringEntity(jsonPayload, StandardCharsets.UTF_8);
//
//            post.setEntity(entity);
//
//            CloseableHttpResponse response = client.execute(post);
//
//            int statusCode = response.getStatusLine().getStatusCode();
//            response.close();
//
//            return statusCode == 200;
//
//        } catch (Exception e) {
//            e.printStackTrace();
//            return false;
//        }
//    }
//}


import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;

public class SmsApiUtil {

    private static final String API_KEY = "MX05zgZoiI8Oks2FDrGuJ3PLtlVmKSNThAanBWw91v4pqjbE6ehUr3qQCO1jZezkX2vPclgbx4Kdy9nB";
    private static final String API_URL = "https://www.fast2sms.com/dev/bulkV2";

    public static boolean sendSms(String phone, String message) {

        try {
            String payload =
                    "route=q" +
                    "&message=" + URLEncoder.encode(message, "UTF-8") +
                    "&language=english" +
                    "&numbers=" + phone;

            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            conn.setRequestMethod("POST");
            conn.setRequestProperty("authorization", API_KEY);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            conn.setDoOutput(true);

            OutputStream os = conn.getOutputStream();
            os.write(payload.getBytes());
            os.flush();
            os.close();

            int responseCode = conn.getResponseCode();
            return responseCode == 200;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}

