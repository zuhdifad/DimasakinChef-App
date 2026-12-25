package com.squareup.picasso;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import com.squareup.picasso.Picasso;

class GetAction extends Action<Void> {
    /* access modifiers changed from: package-private */
    public void complete(Bitmap bitmap, Picasso.LoadedFrom loadedFrom) {
    }

    public void error() {
    }

    GetAction(Picasso picasso, Request request, boolean z, String str, Object obj) {
        super(picasso, null, request, z, false, 0, (Drawable) null, str, obj);
    }
}
