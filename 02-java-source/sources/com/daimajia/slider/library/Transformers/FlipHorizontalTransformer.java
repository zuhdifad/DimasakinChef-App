package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class FlipHorizontalTransformer extends BaseTransformer {
    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        float f2 = f * 180.0f;
        ViewHelper.setAlpha(view, (f2 > 90.0f || f2 < -90.0f) ? 0.0f : 1.0f);
        ViewHelper.setPivotY(view, ((float) view.getHeight()) * 0.5f);
        ViewHelper.setPivotX(view, ((float) view.getWidth()) * 0.5f);
        ViewHelper.setRotationY(view, f2);
    }
}
