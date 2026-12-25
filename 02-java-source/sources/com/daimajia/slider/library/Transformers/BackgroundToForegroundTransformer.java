package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class BackgroundToForegroundTransformer extends BaseTransformer {
    private static final float min(float f, float f2) {
        return f < f2 ? f2 : f;
    }

    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        float height = (float) view.getHeight();
        float width = (float) view.getWidth();
        float f2 = 1.0f;
        int i = (f > 0.0f ? 1 : (f == 0.0f ? 0 : -1));
        if (i >= 0) {
            f2 = Math.abs(1.0f - f);
        }
        float min = min(f2, 0.5f);
        ViewHelper.setScaleX(view, min);
        ViewHelper.setScaleY(view, min);
        ViewHelper.setPivotX(view, width * 0.5f);
        ViewHelper.setPivotY(view, height * 0.5f);
        ViewHelper.setTranslationX(view, i < 0 ? width * f : (-width) * f * 0.25f);
    }
}
