package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class RotateDownTransformer extends BaseTransformer {
    private static final float ROT_MOD = -15.0f;

    /* access modifiers changed from: protected */
    public boolean isPagingEnabled() {
        return true;
    }

    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        ViewHelper.setPivotX(view, ((float) view.getWidth()) * 0.5f);
        ViewHelper.setPivotY(view, (float) view.getHeight());
        ViewHelper.setRotation(view, f * ROT_MOD * -1.25f);
    }
}
