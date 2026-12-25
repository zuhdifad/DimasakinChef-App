package com.squareup.picasso;

import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import com.squareup.picasso.Picasso;
import com.squareup.picasso.RequestHandler;
import java.io.IOException;
import java.io.InputStream;

class ContentStreamRequestHandler extends RequestHandler {
    final Context context;

    ContentStreamRequestHandler(Context context2) {
        this.context = context2;
    }

    public boolean canHandleRequest(Request request) {
        return "content".equals(request.uri.getScheme());
    }

    public RequestHandler.Result load(Request request) throws IOException {
        return new RequestHandler.Result(decodeContentStream(request), Picasso.LoadedFrom.DISK);
    }

    /* access modifiers changed from: protected */
    public Bitmap decodeContentStream(Request request) throws IOException {
        ContentResolver contentResolver = this.context.getContentResolver();
        BitmapFactory.Options createBitmapOptions = createBitmapOptions(request);
        InputStream inputStream = null;
        if (requiresInSampleSize(createBitmapOptions)) {
            try {
                InputStream openInputStream = contentResolver.openInputStream(request.uri);
                try {
                    BitmapFactory.decodeStream(openInputStream, (Rect) null, createBitmapOptions);
                    Utils.closeQuietly(openInputStream);
                    calculateInSampleSize(request.targetWidth, request.targetHeight, createBitmapOptions, request);
                } catch (Throwable th) {
                    th = th;
                    inputStream = openInputStream;
                    Utils.closeQuietly(inputStream);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                Utils.closeQuietly(inputStream);
                throw th;
            }
        }
        InputStream openInputStream2 = contentResolver.openInputStream(request.uri);
        try {
            return BitmapFactory.decodeStream(openInputStream2, (Rect) null, createBitmapOptions);
        } finally {
            Utils.closeQuietly(openInputStream2);
        }
    }
}
