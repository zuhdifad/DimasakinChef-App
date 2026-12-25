package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class RotateUpTransformer extends BaseTransformer {
    private static final float ROT_MOD = -15.0f;

    /* access modifiers changed from: protected */
    public boolean isPagingEnabled() {
        return true;
    }

    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        float f2 = f * ROT_MOD;
        ViewHelper.setPivotX(view, ((float) view.getWidth()) * 0.5f);
        ViewHelper.setPivotY(view, 0.0f);
        ViewHelper.setTranslationX(view, 0.0f);
        ViewHelper.setRotation(view, f2);
    }
}
