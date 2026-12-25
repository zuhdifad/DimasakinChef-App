package com.squareup.picasso;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.net.Uri;
import com.squareup.picasso.Picasso;
import com.squareup.picasso.RequestHandler;
import java.io.IOException;
import java.io.InputStream;

class AssetRequestHandler extends RequestHandler {
    protected static final String ANDROID_ASSET = "android_asset";
    private static final int ASSET_PREFIX_LENGTH = 22;
    private final AssetManager assetManager;

    public AssetRequestHandler(Context context) {
        this.assetManager = context.getAssets();
    }

    public boolean canHandleRequest(Request request) {
        Uri uri = request.uri;
        if (!"file".equals(uri.getScheme()) || uri.getPathSegments().isEmpty() || !ANDROID_ASSET.equals(uri.getPathSegments().get(0))) {
            return false;
        }
        return true;
    }

    public RequestHandler.Result load(Request request) throws IOException {
        return new RequestHandler.Result(decodeAsset(request, request.uri.toString().substring(ASSET_PREFIX_LENGTH)), Picasso.LoadedFrom.DISK);
    }

    /* access modifiers changed from: package-private */
    public Bitmap decodeAsset(Request request, String str) throws IOException {
        BitmapFactory.Options createBitmapOptions = createBitmapOptions(request);
        InputStream inputStream = null;
        if (requiresInSampleSize(createBitmapOptions)) {
            try {
                InputStream open = this.assetManager.open(str);
                try {
                    BitmapFactory.decodeStream(open, (Rect) null, createBitmapOptions);
                    Utils.closeQuietly(open);
                    calculateInSampleSize(request.targetWidth, request.targetHeight, createBitmapOptions, request);
                } catch (Throwable th) {
                    th = th;
                    inputStream = open;
                    Utils.closeQuietly(inputStream);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
                Utils.closeQuietly(inputStream);
                throw th;
            }
        }
        InputStream open2 = this.assetManager.open(str);
        try {
            return BitmapFactory.decodeStream(open2, (Rect) null, createBitmapOptions);
        } finally {
            Utils.closeQuietly(open2);
        }
    }
}
