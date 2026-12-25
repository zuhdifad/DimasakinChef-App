package com.daimajia.slider.library;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Handler;
import android.os.Message;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.Interpolator;
import android.widget.RelativeLayout;
import androidx.viewpager.widget.PagerAdapter;
import com.daimajia.slider.library.Animations.BaseAnimationInterface;
import com.daimajia.slider.library.Indicators.PagerIndicator;
import com.daimajia.slider.library.SliderTypes.BaseSliderView;
import com.daimajia.slider.library.Transformers.AccordionTransformer;
import com.daimajia.slider.library.Transformers.BackgroundToForegroundTransformer;
import com.daimajia.slider.library.Transformers.BaseTransformer;
import com.daimajia.slider.library.Transformers.CubeInTransformer;
import com.daimajia.slider.library.Transformers.DefaultTransformer;
import com.daimajia.slider.library.Transformers.DepthPageTransformer;
import com.daimajia.slider.library.Transformers.FadeTransformer;
import com.daimajia.slider.library.Transformers.FlipHorizontalTransformer;
import com.daimajia.slider.library.Transformers.FlipPageViewTransformer;
import com.daimajia.slider.library.Transformers.ForegroundToBackgroundTransformer;
import com.daimajia.slider.library.Transformers.RotateDownTransformer;
import com.daimajia.slider.library.Transformers.RotateUpTransformer;
import com.daimajia.slider.library.Transformers.StackTransformer;
import com.daimajia.slider.library.Transformers.TabletTransformer;
import com.daimajia.slider.library.Transformers.ZoomInTransformer;
import com.daimajia.slider.library.Transformers.ZoomOutSlideTransformer;
import com.daimajia.slider.library.Transformers.ZoomOutTransformer;
import com.daimajia.slider.library.Tricks.FixedSpeedScroller;
import com.daimajia.slider.library.Tricks.InfinitePagerAdapter;
import com.daimajia.slider.library.Tricks.InfiniteViewPager;
import com.daimajia.slider.library.Tricks.ViewPagerEx;
import java.lang.reflect.Field;
import java.util.Timer;
import java.util.TimerTask;

public class SliderLayout extends RelativeLayout {
    private boolean mAutoCycle;
    private boolean mAutoRecover;
    private Context mContext;
    private BaseAnimationInterface mCustomAnimation;
    private TimerTask mCycleTask;
    private Timer mCycleTimer;
    private boolean mCycling;
    private PagerIndicator mIndicator;
    private PagerIndicator.IndicatorVisibility mIndicatorVisibility;
    private TimerTask mResumingTask;
    private Timer mResumingTimer;
    private SliderAdapter mSliderAdapter;
    private long mSliderDuration;
    private int mTransformerId;
    private int mTransformerSpan;
    private InfiniteViewPager mViewPager;
    private BaseTransformer mViewPagerTransformer;
    /* access modifiers changed from: private */
    public Handler mh;

    public SliderLayout(Context context) {
        this(context, (AttributeSet) null);
    }

    public SliderLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.SliderStyle);
    }

    public SliderLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mAutoRecover = true;
        this.mTransformerSpan = 1100;
        this.mSliderDuration = 4000;
        this.mIndicatorVisibility = PagerIndicator.IndicatorVisibility.Visible;
        this.mh = new Handler() {
            public void handleMessage(Message message) {
                super.handleMessage(message);
                SliderLayout.this.moveNextPosition(true);
            }
        };
        this.mContext = context;
        LayoutInflater.from(context).inflate(R.layout.slider_layout, this, true);
        int i2 = 0;
        TypedArray obtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, R.styleable.SliderLayout, i, 0);
        this.mTransformerSpan = obtainStyledAttributes.getInteger(R.styleable.SliderLayout_pager_animation_span, 1100);
        this.mTransformerId = obtainStyledAttributes.getInt(R.styleable.SliderLayout_pager_animation, Transformer.Default.ordinal());
        this.mAutoCycle = obtainStyledAttributes.getBoolean(R.styleable.SliderLayout_auto_cycle, true);
        int i3 = obtainStyledAttributes.getInt(R.styleable.SliderLayout_indicator_visibility, 0);
        PagerIndicator.IndicatorVisibility[] values = PagerIndicator.IndicatorVisibility.values();
        int length = values.length;
        while (true) {
            if (i2 >= length) {
                break;
            }
            PagerIndicator.IndicatorVisibility indicatorVisibility = values[i2];
            if (indicatorVisibility.ordinal() == i3) {
                this.mIndicatorVisibility = indicatorVisibility;
                break;
            }
            i2++;
        }
        this.mSliderAdapter = new SliderAdapter(this.mContext);
        InfinitePagerAdapter infinitePagerAdapter = new InfinitePagerAdapter(this.mSliderAdapter);
        InfiniteViewPager infiniteViewPager = (InfiniteViewPager) findViewById(R.id.daimajia_slider_viewpager);
        this.mViewPager = infiniteViewPager;
        infiniteViewPager.setAdapter(infinitePagerAdapter);
        this.mViewPager.setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View view, MotionEvent motionEvent) {
                if (motionEvent.getAction() != 1) {
                    return false;
                }
                SliderLayout.this.recoverCycle();
                return false;
            }
        });
        obtainStyledAttributes.recycle();
        setPresetIndicator(PresetIndicators.Center_Bottom);
        setPresetTransformer(this.mTransformerId);
        setSliderTransformDuration(this.mTransformerSpan, (Interpolator) null);
        setIndicatorVisibility(this.mIndicatorVisibility);
        if (this.mAutoCycle) {
            startAutoCycle();
        }
    }

    public void addOnPageChangeListener(ViewPagerEx.OnPageChangeListener onPageChangeListener) {
        if (onPageChangeListener != null) {
            this.mViewPager.addOnPageChangeListener(onPageChangeListener);
        }
    }

    public void removeOnPageChangeListener(ViewPagerEx.OnPageChangeListener onPageChangeListener) {
        this.mViewPager.removeOnPageChangeListener(onPageChangeListener);
    }

    public void setCustomIndicator(PagerIndicator pagerIndicator) {
        PagerIndicator pagerIndicator2 = this.mIndicator;
        if (pagerIndicator2 != null) {
            pagerIndicator2.destroySelf();
        }
        this.mIndicator = pagerIndicator;
        pagerIndicator.setIndicatorVisibility(this.mIndicatorVisibility);
        this.mIndicator.setViewPager(this.mViewPager);
        this.mIndicator.redraw();
    }

    public <T extends BaseSliderView> void addSlider(T t) {
        this.mSliderAdapter.addSlider(t);
    }

    public void startAutoCycle() {
        startAutoCycle(1000, this.mSliderDuration, this.mAutoRecover);
    }

    public void startAutoCycle(long j, long j2, boolean z) {
        Timer timer = this.mCycleTimer;
        if (timer != null) {
            timer.cancel();
        }
        TimerTask timerTask = this.mCycleTask;
        if (timerTask != null) {
            timerTask.cancel();
        }
        TimerTask timerTask2 = this.mResumingTask;
        if (timerTask2 != null) {
            timerTask2.cancel();
        }
        Timer timer2 = this.mResumingTimer;
        if (timer2 != null) {
            timer2.cancel();
        }
        this.mSliderDuration = j2;
        this.mCycleTimer = new Timer();
        this.mAutoRecover = z;
        AnonymousClass3 r1 = new TimerTask() {
            public void run() {
                SliderLayout.this.mh.sendEmptyMessage(0);
            }
        };
        this.mCycleTask = r1;
        this.mCycleTimer.schedule(r1, j, this.mSliderDuration);
        this.mCycling = true;
        this.mAutoCycle = true;
    }

    private void pauseAutoCycle() {
        if (this.mCycling) {
            this.mCycleTimer.cancel();
            this.mCycleTask.cancel();
            this.mCycling = false;
        } else if (this.mResumingTimer != null && this.mResumingTask != null) {
            recoverCycle();
        }
    }

    public void setDuration(long j) {
        if (j >= 500) {
            this.mSliderDuration = j;
            if (this.mAutoCycle && this.mCycling) {
                startAutoCycle();
            }
        }
    }

    public void stopAutoCycle() {
        TimerTask timerTask = this.mCycleTask;
        if (timerTask != null) {
            timerTask.cancel();
        }
        Timer timer = this.mCycleTimer;
        if (timer != null) {
            timer.cancel();
        }
        Timer timer2 = this.mResumingTimer;
        if (timer2 != null) {
            timer2.cancel();
        }
        TimerTask timerTask2 = this.mResumingTask;
        if (timerTask2 != null) {
            timerTask2.cancel();
        }
        this.mAutoCycle = false;
        this.mCycling = false;
    }

    /* access modifiers changed from: private */
    public void recoverCycle() {
        Timer timer;
        if (this.mAutoRecover && this.mAutoCycle && !this.mCycling) {
            if (!(this.mResumingTask == null || (timer = this.mResumingTimer) == null)) {
                timer.cancel();
                this.mResumingTask.cancel();
            }
            this.mResumingTimer = new Timer();
            AnonymousClass4 r0 = new TimerTask() {
                public void run() {
                    SliderLayout.this.startAutoCycle();
                }
            };
            this.mResumingTask = r0;
            this.mResumingTimer.schedule(r0, 6000);
        }
    }

    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() != 0) {
            return false;
        }
        pauseAutoCycle();
        return false;
    }

    public void setPagerTransformer(boolean z, BaseTransformer baseTransformer) {
        this.mViewPagerTransformer = baseTransformer;
        baseTransformer.setCustomAnimationInterface(this.mCustomAnimation);
        this.mViewPager.setPageTransformer(z, this.mViewPagerTransformer);
    }

    public void setSliderTransformDuration(int i, Interpolator interpolator) {
        try {
            Field declaredField = ViewPagerEx.class.getDeclaredField("mScroller");
            declaredField.setAccessible(true);
            declaredField.set(this.mViewPager, new FixedSpeedScroller(this.mViewPager.getContext(), interpolator, i));
        } catch (Exception unused) {
        }
    }

    public enum Transformer {
        Default("Default"),
        Accordion("Accordion"),
        Background2Foreground("Background2Foreground"),
        CubeIn("CubeIn"),
        DepthPage("DepthPage"),
        Fade("Fade"),
        FlipHorizontal("FlipHorizontal"),
        FlipPage("FlipPage"),
        Foreground2Background("Foreground2Background"),
        RotateDown("RotateDown"),
        RotateUp("RotateUp"),
        Stack("Stack"),
        Tablet("Tablet"),
        ZoomIn("ZoomIn"),
        ZoomOutSlide("ZoomOutSlide"),
        ZoomOut("ZoomOut");
        
        private final String name;

        private Transformer(String str) {
            this.name = str;
        }

        public String toString() {
            return this.name;
        }

        public boolean equals(String str) {
            if (str == null) {
                return false;
            }
            return this.name.equals(str);
        }
    }

    public void setPresetTransformer(int i) {
        for (Transformer transformer : Transformer.values()) {
            if (transformer.ordinal() == i) {
                setPresetTransformer(transformer);
                return;
            }
        }
    }

    public void setPresetTransformer(String str) {
        for (Transformer transformer : Transformer.values()) {
            if (transformer.equals(str)) {
                setPresetTransformer(transformer);
                return;
            }
        }
    }

    public void setCustomAnimation(BaseAnimationInterface baseAnimationInterface) {
        this.mCustomAnimation = baseAnimationInterface;
        BaseTransformer baseTransformer = this.mViewPagerTransformer;
        if (baseTransformer != null) {
            baseTransformer.setCustomAnimationInterface(baseAnimationInterface);
        }
    }

    /* renamed from: com.daimajia.slider.library.SliderLayout$5  reason: invalid class name */
    static /* synthetic */ class AnonymousClass5 {
        static final /* synthetic */ int[] $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer;

        /* JADX WARNING: Can't wrap try/catch for region: R(32:0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|(3:31|32|34)) */
        /* JADX WARNING: Can't wrap try/catch for region: R(34:0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|34) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:11:0x003e */
        /* JADX WARNING: Missing exception handler attribute for start block: B:13:0x0049 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:15:0x0054 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:17:0x0060 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:19:0x006c */
        /* JADX WARNING: Missing exception handler attribute for start block: B:21:0x0078 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:23:0x0084 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:25:0x0090 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:27:0x009c */
        /* JADX WARNING: Missing exception handler attribute for start block: B:29:0x00a8 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:31:0x00b4 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:9:0x0033 */
        static {
            /*
                com.daimajia.slider.library.SliderLayout$Transformer[] r0 = com.daimajia.slider.library.SliderLayout.Transformer.values()
                int r0 = r0.length
                int[] r0 = new int[r0]
                $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer = r0
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Default     // Catch:{ NoSuchFieldError -> 0x0012 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0012 }
                r2 = 1
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0012 }
            L_0x0012:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x001d }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Accordion     // Catch:{ NoSuchFieldError -> 0x001d }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x001d }
                r2 = 2
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x001d }
            L_0x001d:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0028 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Background2Foreground     // Catch:{ NoSuchFieldError -> 0x0028 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0028 }
                r2 = 3
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0028 }
            L_0x0028:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0033 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.CubeIn     // Catch:{ NoSuchFieldError -> 0x0033 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0033 }
                r2 = 4
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0033 }
            L_0x0033:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x003e }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.DepthPage     // Catch:{ NoSuchFieldError -> 0x003e }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x003e }
                r2 = 5
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x003e }
            L_0x003e:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0049 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Fade     // Catch:{ NoSuchFieldError -> 0x0049 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0049 }
                r2 = 6
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0049 }
            L_0x0049:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0054 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.FlipHorizontal     // Catch:{ NoSuchFieldError -> 0x0054 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0054 }
                r2 = 7
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0054 }
            L_0x0054:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0060 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.FlipPage     // Catch:{ NoSuchFieldError -> 0x0060 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0060 }
                r2 = 8
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0060 }
            L_0x0060:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x006c }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Foreground2Background     // Catch:{ NoSuchFieldError -> 0x006c }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x006c }
                r2 = 9
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x006c }
            L_0x006c:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0078 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.RotateDown     // Catch:{ NoSuchFieldError -> 0x0078 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0078 }
                r2 = 10
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0078 }
            L_0x0078:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0084 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.RotateUp     // Catch:{ NoSuchFieldError -> 0x0084 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0084 }
                r2 = 11
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0084 }
            L_0x0084:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x0090 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Stack     // Catch:{ NoSuchFieldError -> 0x0090 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x0090 }
                r2 = 12
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x0090 }
            L_0x0090:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x009c }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.Tablet     // Catch:{ NoSuchFieldError -> 0x009c }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x009c }
                r2 = 13
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x009c }
            L_0x009c:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x00a8 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.ZoomIn     // Catch:{ NoSuchFieldError -> 0x00a8 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x00a8 }
                r2 = 14
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x00a8 }
            L_0x00a8:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x00b4 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.ZoomOutSlide     // Catch:{ NoSuchFieldError -> 0x00b4 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x00b4 }
                r2 = 15
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x00b4 }
            L_0x00b4:
                int[] r0 = $SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer     // Catch:{ NoSuchFieldError -> 0x00c0 }
                com.daimajia.slider.library.SliderLayout$Transformer r1 = com.daimajia.slider.library.SliderLayout.Transformer.ZoomOut     // Catch:{ NoSuchFieldError -> 0x00c0 }
                int r1 = r1.ordinal()     // Catch:{ NoSuchFieldError -> 0x00c0 }
                r2 = 16
                r0[r1] = r2     // Catch:{ NoSuchFieldError -> 0x00c0 }
            L_0x00c0:
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: com.daimajia.slider.library.SliderLayout.AnonymousClass5.<clinit>():void");
        }
    }

    public void setPresetTransformer(Transformer transformer) {
        BaseTransformer baseTransformer;
        switch (AnonymousClass5.$SwitchMap$com$daimajia$slider$library$SliderLayout$Transformer[transformer.ordinal()]) {
            case 1:
                baseTransformer = new DefaultTransformer();
                break;
            case 2:
                baseTransformer = new AccordionTransformer();
                break;
            case 3:
                baseTransformer = new BackgroundToForegroundTransformer();
                break;
            case 4:
                baseTransformer = new CubeInTransformer();
                break;
            case 5:
                baseTransformer = new DepthPageTransformer();
                break;
            case 6:
                baseTransformer = new FadeTransformer();
                break;
            case 7:
                baseTransformer = new FlipHorizontalTransformer();
                break;
            case 8:
                baseTransformer = new FlipPageViewTransformer();
                break;
            case 9:
                baseTransformer = new ForegroundToBackgroundTransformer();
                break;
            case 10:
                baseTransformer = new RotateDownTransformer();
                break;
            case 11:
                baseTransformer = new RotateUpTransformer();
                break;
            case 12:
                baseTransformer = new StackTransformer();
                break;
            case 13:
                baseTransformer = new TabletTransformer();
                break;
            case 14:
                baseTransformer = new ZoomInTransformer();
                break;
            case 15:
                baseTransformer = new ZoomOutSlideTransformer();
                break;
            case 16:
                baseTransformer = new ZoomOutTransformer();
                break;
            default:
                baseTransformer = null;
                break;
        }
        setPagerTransformer(true, baseTransformer);
    }

    public void setIndicatorVisibility(PagerIndicator.IndicatorVisibility indicatorVisibility) {
        PagerIndicator pagerIndicator = this.mIndicator;
        if (pagerIndicator != null) {
            pagerIndicator.setIndicatorVisibility(indicatorVisibility);
        }
    }

    public PagerIndicator.IndicatorVisibility getIndicatorVisibility() {
        PagerIndicator pagerIndicator = this.mIndicator;
        if (pagerIndicator == null) {
            return pagerIndicator.getIndicatorVisibility();
        }
        return PagerIndicator.IndicatorVisibility.Invisible;
    }

    public PagerIndicator getPagerIndicator() {
        return this.mIndicator;
    }

    public enum PresetIndicators {
        Center_Bottom("Center_Bottom", R.id.default_center_bottom_indicator),
        Right_Bottom("Right_Bottom", R.id.default_bottom_right_indicator),
        Left_Bottom("Left_Bottom", R.id.default_bottom_left_indicator),
        Center_Top("Center_Top", R.id.default_center_top_indicator),
        Right_Top("Right_Top", R.id.default_center_top_right_indicator),
        Left_Top("Left_Top", R.id.default_center_top_left_indicator);
        
        private final int id;
        private final String name;

        private PresetIndicators(String str, int i) {
            this.name = str;
            this.id = i;
        }

        public String toString() {
            return this.name;
        }

        public int getResourceId() {
            return this.id;
        }
    }

    public void setPresetIndicator(PresetIndicators presetIndicators) {
        setCustomIndicator((PagerIndicator) findViewById(presetIndicators.getResourceId()));
    }

    private InfinitePagerAdapter getWrapperAdapter() {
        PagerAdapter adapter = this.mViewPager.getAdapter();
        if (adapter != null) {
            return (InfinitePagerAdapter) adapter;
        }
        return null;
    }

    private SliderAdapter getRealAdapter() {
        PagerAdapter adapter = this.mViewPager.getAdapter();
        if (adapter != null) {
            return ((InfinitePagerAdapter) adapter).getRealAdapter();
        }
        return null;
    }

    public int getCurrentPosition() {
        if (getRealAdapter() != null) {
            return this.mViewPager.getCurrentItem() % getRealAdapter().getCount();
        }
        throw new IllegalStateException("You did not set a slider adapter");
    }

    public BaseSliderView getCurrentSlider() {
        if (getRealAdapter() != null) {
            return getRealAdapter().getSliderView(this.mViewPager.getCurrentItem() % getRealAdapter().getCount());
        }
        throw new IllegalStateException("You did not set a slider adapter");
    }

    public void removeSliderAt(int i) {
        if (getRealAdapter() != null) {
            getRealAdapter().removeSliderAt(i);
            InfiniteViewPager infiniteViewPager = this.mViewPager;
            infiniteViewPager.setCurrentItem(infiniteViewPager.getCurrentItem(), false);
        }
    }

    public void removeAllSliders() {
        if (getRealAdapter() != null) {
            int count = getRealAdapter().getCount();
            getRealAdapter().removeAllSliders();
            InfiniteViewPager infiniteViewPager = this.mViewPager;
            infiniteViewPager.setCurrentItem(infiniteViewPager.getCurrentItem() + count, false);
        }
    }

    public void setCurrentPosition(int i, boolean z) {
        if (getRealAdapter() == null) {
            throw new IllegalStateException("You did not set a slider adapter");
        } else if (i < getRealAdapter().getCount()) {
            this.mViewPager.setCurrentItem((i - (this.mViewPager.getCurrentItem() % getRealAdapter().getCount())) + this.mViewPager.getCurrentItem(), z);
        } else {
            throw new IllegalStateException("Item position is not exist");
        }
    }

    public void setCurrentPosition(int i) {
        setCurrentPosition(i, true);
    }

    public void movePrevPosition(boolean z) {
        if (getRealAdapter() != null) {
            InfiniteViewPager infiniteViewPager = this.mViewPager;
            infiniteViewPager.setCurrentItem(infiniteViewPager.getCurrentItem() - 1, z);
            return;
        }
        throw new IllegalStateException("You did not set a slider adapter");
    }

    public void movePrevPosition() {
        movePrevPosition(true);
    }

    public void moveNextPosition(boolean z) {
        if (getRealAdapter() != null) {
            InfiniteViewPager infiniteViewPager = this.mViewPager;
            infiniteViewPager.setCurrentItem(infiniteViewPager.getCurrentItem() + 1, z);
            return;
        }
        throw new IllegalStateException("You did not set a slider adapter");
    }

    public void moveNextPosition() {
        moveNextPosition(true);
    }
}
