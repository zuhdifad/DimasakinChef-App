package com.daimajia.slider.library.Transformers;

import android.view.View;
import com.nineoldandroids.view.ViewHelper;

public class FadeTransformer extends BaseTransformer {
    /* access modifiers changed from: protected */
    public void onTransform(View view, float f) {
        if (f < -1.0f || f > 1.0f) {
            ViewHelper.setAlpha(view, 0.6f);
            return;
        }
        int i = (f > 0.0f ? 1 : (f == 0.0f ? 0 : -1));
        if (i <= 0 || f <= 1.0f) {
            ViewHelper.setAlpha(view, i <= 0 ? f + 1.0f : 1.0f - f);
        } else if (f == 0.0f) {
            ViewHelper.setAlpha(view, 1.0f);
        }
    }
}
