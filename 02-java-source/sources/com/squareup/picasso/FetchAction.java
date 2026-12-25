package com.squareup.picasso;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import com.squareup.picasso.Picasso;

class FetchAction extends Action<Object> {
    private final Object target = new Object();

    /* access modifiers changed from: package-private */
    public void complete(Bitmap bitmap, Picasso.LoadedFrom loadedFrom) {
    }

    public void error() {
    }

    FetchAction(Picasso picasso, Request request, boolean z, String str, Object obj) {
        super(picasso, null, request, z, false, 0, (Drawable) null, str, obj);
    }

    /* access modifiers changed from: package-private */
    public Object getTarget() {
        return this.target;
    }
}
