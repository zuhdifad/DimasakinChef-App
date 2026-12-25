package com.squareup.picasso;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import com.squareup.picasso.Picasso;
import java.lang.ref.ReferenceQueue;
import java.lang.ref.WeakReference;

abstract class Action<T> {
    boolean cancelled;
    final Drawable errorDrawable;
    final int errorResId;
    final String key;
    final boolean noFade;
    final Picasso picasso;
    final Request request;
    final boolean skipCache;
    final Object tag;
    final WeakReference<T> target;
    boolean willReplay;

    /* access modifiers changed from: package-private */
    public abstract void complete(Bitmap bitmap, Picasso.LoadedFrom loadedFrom);

    /* access modifiers changed from: package-private */
    public abstract void error();

    static class RequestWeakReference<M> extends WeakReference<M> {
        final Action action;

        public RequestWeakReference(Action action2, M m, ReferenceQueue<? super M> referenceQueue) {
            super(m, referenceQueue);
            this.action = action2;
        }
    }

    Action(Picasso picasso2, T t, Request request2, boolean z, boolean z2, int i, Drawable drawable, String str, Object obj) {
        RequestWeakReference requestWeakReference;
        this.picasso = picasso2;
        this.request = request2;
        if (t == null) {
            requestWeakReference = null;
        } else {
            requestWeakReference = new RequestWeakReference(this, t, picasso2.referenceQueue);
        }
        this.target = requestWeakReference;
        this.skipCache = z;
        this.noFade = z2;
        this.errorResId = i;
        this.errorDrawable = drawable;
        this.key = str;
        this.tag = obj == null ? this : obj;
    }

    /* access modifiers changed from: package-private */
    public void cancel() {
        this.cancelled = true;
    }

    /* access modifiers changed from: package-private */
    public Request getRequest() {
        return this.request;
    }

    /* access modifiers changed from: package-private */
    public T getTarget() {
        WeakReference<T> weakReference = this.target;
        if (weakReference == null) {
            return null;
        }
        return weakReference.get();
    }

    /* access modifiers changed from: package-private */
    public String getKey() {
        return this.key;
    }

    /* access modifiers changed from: package-private */
    public boolean isCancelled() {
        return this.cancelled;
    }

    /* access modifiers changed from: package-private */
    public boolean willReplay() {
        return this.willReplay;
    }

    /* access modifiers changed from: package-private */
    public Picasso getPicasso() {
        return this.picasso;
    }

    /* access modifiers changed from: package-private */
    public Picasso.Priority getPriority() {
        return this.request.priority;
    }

    /* access modifiers changed from: package-private */
    public Object getTag() {
        return this.tag;
    }
}
