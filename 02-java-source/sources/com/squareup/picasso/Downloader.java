package com.squareup.picasso;

import android.graphics.Bitmap;
import android.net.Uri;
import java.io.IOException;
import java.io.InputStream;

public interface Downloader {
    Response load(Uri uri, boolean z) throws IOException;

    void shutdown();

    public static class ResponseException extends IOException {
        public ResponseException(String str) {
            super(str);
        }
    }

    public static class Response {
        final Bitmap bitmap;
        final boolean cached;
        final long contentLength;
        final InputStream stream;

        public Response(Bitmap bitmap2, boolean z) {
            if (bitmap2 != null) {
                this.stream = null;
                this.bitmap = bitmap2;
                this.cached = z;
                this.contentLength = -1;
                return;
            }
            throw new IllegalArgumentException("Bitmap may not be null.");
        }

        @Deprecated
        public Response(InputStream inputStream, boolean z) {
            this(inputStream, z, -1);
        }

        @Deprecated
        public Response(Bitmap bitmap2, boolean z, long j) {
            this(bitmap2, z);
        }

        public Response(InputStream inputStream, boolean z, long j) {
            if (inputStream != null) {
                this.stream = inputStream;
                this.bitmap = null;
                this.cached = z;
                this.contentLength = j;
                return;
            }
            throw new IllegalArgumentException("Stream may not be null.");
        }

        public InputStream getInputStream() {
            return this.stream;
        }

        public Bitmap getBitmap() {
            return this.bitmap;
        }

        public long getContentLength() {
            return this.contentLength;
        }
    }
}
