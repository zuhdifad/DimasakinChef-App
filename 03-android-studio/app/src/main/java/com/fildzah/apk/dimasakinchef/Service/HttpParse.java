package com.fildzah.apk.dimasakinchef.Service;

import com.bumptech.glide.load.Key;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.UnsupportedEncodingException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Map;

public class HttpParse {
    String FinalHttpData = "";
    String Result;
    BufferedReader bufferedReader;
    BufferedWriter bufferedWriter;
    OutputStream outputStream;
    StringBuilder stringBuilder = new StringBuilder();
    URL url;

    public String postRequest(HashMap<String, String> hashMap, String str) {
        try {
            URL url2 = new URL(str);
            this.url = url2;
            HttpURLConnection httpURLConnection = (HttpURLConnection) url2.openConnection();
            httpURLConnection.setReadTimeout(14000);
            httpURLConnection.setConnectTimeout(14000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setDoInput(true);
            httpURLConnection.setDoOutput(true);
            this.outputStream = httpURLConnection.getOutputStream();
            BufferedWriter bufferedWriter2 = new BufferedWriter(new OutputStreamWriter(this.outputStream, Key.STRING_CHARSET_NAME));
            this.bufferedWriter = bufferedWriter2;
            bufferedWriter2.write(FinalDataParse(hashMap));
            this.bufferedWriter.flush();
            this.bufferedWriter.close();
            this.outputStream.close();
            if (httpURLConnection.getResponseCode() == 200) {
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream()));
                this.bufferedReader = bufferedReader2;
                this.FinalHttpData = bufferedReader2.readLine();
            } else {
                this.FinalHttpData = "Something Went Wrong";
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return this.FinalHttpData;
    }

    public String FinalDataParse(HashMap<String, String> hashMap) throws UnsupportedEncodingException {
        for (Map.Entry next : hashMap.entrySet()) {
            this.stringBuilder.append("&");
            this.stringBuilder.append(URLEncoder.encode((String) next.getKey(), Key.STRING_CHARSET_NAME));
            this.stringBuilder.append("=");
            this.stringBuilder.append(URLEncoder.encode((String) next.getValue(), Key.STRING_CHARSET_NAME));
        }
        String sb = this.stringBuilder.toString();
        this.Result = sb;
        return sb;
    }
}
