package com.daimajia.slider.library.SliderTypes;

import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import com.daimajia.slider.library.R;
import com.squareup.picasso.Callback;
import com.squareup.picasso.Picasso;
import com.squareup.picasso.RequestCreator;
import java.io.File;

public abstract class BaseSliderView {
    private Bundle mBundle;
    protected Context mContext;
    private String mDescription;
    private int mEmptyPlaceHolderRes;
    private boolean mErrorDisappear;
    private int mErrorPlaceHolderRes;
    private File mFile;
    /* access modifiers changed from: private */
    public ImageLoadListener mLoadListener;
    protected OnSliderClickListener mOnSliderClickListener;
    private Picasso mPicasso;
    private int mRes;
    private ScaleType mScaleType = ScaleType.Fit;
    private String mUrl;

    public interface ImageLoadListener {
        void onEnd(boolean z, BaseSliderView baseSliderView);

        void onStart(BaseSliderView baseSliderView);
    }

    public interface OnSliderClickListener {
        void onSliderClick(BaseSliderView baseSliderView);
    }

    public enum ScaleType {
        CenterCrop,
        CenterInside,
        Fit,
        FitCenterCrop
    }

    public abstract View getView();

    protected BaseSliderView(Context context) {
        this.mContext = context;
    }

    public BaseSliderView empty(int i) {
        this.mEmptyPlaceHolderRes = i;
        return this;
    }

    public BaseSliderView errorDisappear(boolean z) {
        this.mErrorDisappear = z;
        return this;
    }

    public BaseSliderView error(int i) {
        this.mErrorPlaceHolderRes = i;
        return this;
    }

    public BaseSliderView description(String str) {
        this.mDescription = str;
        return this;
    }

    public BaseSliderView image(String str) {
        if (this.mFile == null && this.mRes == 0) {
            this.mUrl = str;
            return this;
        }
        throw new IllegalStateException("Call multi image function,you only have permission to call it once");
    }

    public BaseSliderView image(File file) {
        if (this.mUrl == null && this.mRes == 0) {
            this.mFile = file;
            return this;
        }
        throw new IllegalStateException("Call multi image function,you only have permission to call it once");
    }

    public BaseSliderView image(int i) {
        if (this.mUrl == null && this.mFile == null) {
            this.mRes = i;
            return this;
        }
        throw new IllegalStateException("Call multi image function,you only have permission to call it once");
    }

    public BaseSliderView bundle(Bundle bundle) {
        this.mBundle = bundle;
        return this;
    }

    public String getUrl() {
        return this.mUrl;
    }

    public boolean isErrorDisappear() {
        return this.mErrorDisappear;
    }

    public int getEmpty() {
        return this.mEmptyPlaceHolderRes;
    }

    public int getError() {
        return this.mErrorPlaceHolderRes;
    }

    public String getDescription() {
        return this.mDescription;
    }

    public Context getContext() {
        return this.mContext;
    }

    public BaseSliderView setOnSliderClickListener(OnSliderClickListener onSliderClickListener) {
        this.mOnSliderClickListener = onSliderClickListener;
        return this;
    }

    /* access modifiers changed from: protected */
    public void bindEventAndShow(final View view, ImageView imageView) {
        RequestCreator requestCreator;
        view.setOnClickListener(new View.OnClickListener() {
            public void onClick(View view) {
                if (BaseSliderView.this.mOnSliderClickListener != null) {
                    BaseSliderView.this.mOnSliderClickListener.onSliderClick(this);
                }
            }
        });
        if (imageView != null) {
            ImageLoadListener imageLoadListener = this.mLoadListener;
            if (imageLoadListener != null) {
                imageLoadListener.onStart(this);
            }
            Picasso picasso = this.mPicasso;
            if (picasso == null) {
                picasso = Picasso.with(this.mContext);
            }
            String str = this.mUrl;
            if (str != null) {
                requestCreator = picasso.load(str);
            } else {
                File file = this.mFile;
                if (file != null) {
                    requestCreator = picasso.load(file);
                } else {
                    int i = this.mRes;
                    if (i != 0) {
                        requestCreator = picasso.load(i);
                    } else {
                        return;
                    }
                }
            }
            if (requestCreator != null) {
                if (getEmpty() != 0) {
                    requestCreator.placeholder(getEmpty());
                }
                if (getError() != 0) {
                    requestCreator.error(getError());
                }
                int i2 = AnonymousClass3.$SwitchMap$com$daimajia$slider$library$SliderTypes$BaseSliderView$ScaleType[this.mScaleType.ordinal()];
                if (i2 == 1) {
                    requestCreator.fit();
                } else if (i2 == 2) {
                    requestCreator.fit().centerCrop();
                } else if (i2 == 3) {
                    requestCreator.fit().centerInside();
                }
                requestCreator.into(imageView, new Callback() {
                    public void onSuccess() {
                        if (view.findViewById(R.id.loading_bar) != null) {
                            view.findViewById(R.id.loading_bar).setVisibility(4);
                        }
                    }

                    public void onError() {
                        if (BaseSliderView.this.mLoadListener != null) {
                            BaseSliderView.this.mLoadListener.onEnd(false, this);
                        }
                        if (view.findViewById(R.id.loading_bar) != null) {
                            view.findViewById(R.id.loading_bar).setVisibility(4);
                        }
                    }
                });
            }
        }
    }

    /* renamed from: com.daimajia.slider.library.SliderTypes.BaseSliderView$3  reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] $SwitchMap$com$daimajia$slider$library$SliderTypes$BaseSliderView$ScaleType;

        /* JADX WARNING: Can't wrap try/catch for region: R(6:0|1|2|3|4|(3:5|6|8)) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        static {
            /*
                com.daimajia.slider.library.SliderTypes.BaseSliderView$ScaleType[] r0 = com.daimajia.slider.library.SliderTypes.BaseSliderView.ScaleType.values()
                int r0 = r0.length
                int[] r0 = new int[r0]
                $SwitchMap$com$daimajia$slider$library$SliderTypes$BaseSliderView$ScaleType = r0
                com.daimajia.slider.library.SliderTypes.BaseSliderView$ScaleType r1 = com.daimajia.slider.library.SliderTypes.BaseSliderView.ScaleType.Fit     // Catch:{ NoSuchFieldError -> 0x0012 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0012 }
                r2 = 1
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0012 }
            L_0x0012:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderTypes$BaseSliderView$ScaleType     // Catch:{ NoSuchFieldError -> 0x001d }
                com.daimajia.slider.library.SliderTypes.BaseSliderView$ScaleType r1 = com.daimajia.slider.library.SliderTypes.BaseSliderView.ScaleType.CenterCrop     // Catch:{ NoSuchFieldError -> 0x001d }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x001d }
                r2 = 2
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x001d }
            L_0x001d:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderTypes$BaseSliderView$ScaleType     // Catch:{ NoSuchFieldError -> 0x0028 }
                com.daimajia.slider.library.SliderTypes.BaseSliderView$ScaleType r1 = com.daimajia.slider.library.SliderTypes.BaseSliderView.ScaleType.CenterInside     // Catch:{ NoSuchFieldError -> 0x0028 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0028 }
                r2 = 3
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0028 }
            L_0x0028:
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: com.daimajia.slider.library.SliderTypes.BaseSliderView.AnonymousClass3.<clinit>():void");
        }
    }

    public BaseSliderView setScaleType(ScaleType scaleType) {
        this.mScaleType = scaleType;
        return this;
    }

    public ScaleType getScaleType() {
        return this.mScaleType;
    }

    public void setOnImageLoadListener(ImageLoadListener imageLoadListener) {
        this.mLoadListener = imageLoadListener;
    }

    public Bundle getBundle() {
        return this.mBundle;
    }

    public Picasso getPicasso() {
        return this.mPicasso;
    }

    public void setPicasso(Picasso picasso) {
        this.mPicasso = picasso;
    }
}
