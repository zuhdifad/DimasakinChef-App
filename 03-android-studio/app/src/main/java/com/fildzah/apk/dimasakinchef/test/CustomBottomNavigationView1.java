package com.fildzah.apk.dimasakinchef.test;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.util.AttributeSet;
import androidx.core.content.ContextCompat;
import com.fildzah.apk.dimasakinchef.R;
import com.google.android.material.bottomnavigation.BottomNavigationView;

public class CustomBottomNavigationView1 extends BottomNavigationView {
    private final int CURVE_CIRCLE_RADIUS = 64;
    private Point mFirstCurveControlPoint1 = new Point();
    private Point mFirstCurveControlPoint2 = new Point();
    private Point mFirstCurveEndPoint = new Point();
    private Point mFirstCurveStartPoint = new Point();
    private int mNavigationBarHeight;
    private int mNavigationBarWidth;
    private Paint mPaint;
    private Path mPath;
    private Point mSecondCurveControlPoint1 = new Point();
    private Point mSecondCurveControlPoint2 = new Point();
    private Point mSecondCurveEndPoint = new Point();
    private Point mSecondCurveStartPoint = new Point();

    public CustomBottomNavigationView1(Context context) {
        super(context);
        init();
    }

    public CustomBottomNavigationView1(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public CustomBottomNavigationView1(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init();
    }

    private void init() {
        this.mPath = new Path();
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setStyle(Paint.Style.FILL_AND_STROKE);
        this.mPaint.setColor(ContextCompat.getColor(getContext(), R.color.colorAccent));
        setBackgroundColor(0);
    }

    /* access modifiers changed from: protected */
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.mNavigationBarWidth = getWidth();
        this.mNavigationBarHeight = getHeight();
        this.mFirstCurveStartPoint.set(((this.mNavigationBarWidth / 2) - 128) - 21, 0);
        this.mFirstCurveEndPoint.set(this.mNavigationBarWidth / 2, 80);
        this.mSecondCurveStartPoint = this.mFirstCurveEndPoint;
        this.mSecondCurveEndPoint.set((this.mNavigationBarWidth / 2) + 128 + 21, 0);
        this.mFirstCurveControlPoint1.set(this.mFirstCurveStartPoint.x + 64 + 16, this.mFirstCurveStartPoint.y);
        this.mFirstCurveControlPoint2.set((this.mFirstCurveEndPoint.x - 128) + 64, this.mFirstCurveEndPoint.y);
        this.mSecondCurveControlPoint1.set((this.mSecondCurveStartPoint.x + 128) - 64, this.mSecondCurveStartPoint.y);
        this.mSecondCurveControlPoint2.set(this.mSecondCurveEndPoint.x - 80, this.mSecondCurveEndPoint.y);
        this.mPath.reset();
        this.mPath.moveTo(0.0f, 0.0f);
        this.mPath.lineTo((float) this.mFirstCurveStartPoint.x, (float) this.mFirstCurveStartPoint.y);
        this.mPath.cubicTo((float) this.mFirstCurveControlPoint1.x, (float) this.mFirstCurveControlPoint1.y, (float) this.mFirstCurveControlPoint2.x, (float) this.mFirstCurveControlPoint2.y, (float) this.mFirstCurveEndPoint.x, (float) this.mFirstCurveEndPoint.y);
        this.mPath.cubicTo((float) this.mSecondCurveControlPoint1.x, (float) this.mSecondCurveControlPoint1.y, (float) this.mSecondCurveControlPoint2.x, (float) this.mSecondCurveControlPoint2.y, (float) this.mSecondCurveEndPoint.x, (float) this.mSecondCurveEndPoint.y);
        this.mPath.lineTo((float) this.mNavigationBarWidth, 0.0f);
        this.mPath.lineTo((float) this.mNavigationBarWidth, (float) this.mNavigationBarHeight);
        this.mPath.lineTo(0.0f, (float) this.mNavigationBarHeight);
        this.mPath.close();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawPath(this.mPath, this.mPaint);
    }
}
