package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class ZoomOutTransformer extends BaseTransformer {
    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        float abs = Math.abs(f) + 1.0f;
        ViewHelper.setScaleX(view, abs);
        ViewHelper.setScaleY(view, abs);
        ViewHelper.setPivotX(view, ((float) view.getWidth()) * 0.5f);
        ViewHelper.setPivotY(view, ((float) view.getWidth()) * 0.5f);
        ViewHelper.setAlpha(view, (f < -1.0f || f > 1.0f) ? 0.0f : 1.0f - (abs - 1.0f));
        if (((double) f) < -0.9d) {
            ViewHelper.setTranslationX(view, ((float) view.getWidth()) * f);
        }
    }
}
