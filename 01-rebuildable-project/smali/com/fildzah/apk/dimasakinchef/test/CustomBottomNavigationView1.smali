.class public Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;
.super Lcom/google/android/material/bottomnavigation/BottomNavigationView;
.source "CustomBottomNavigationView1.java"


# instance fields
.field private final CURVE_CIRCLE_RADIUS:I

.field private mFirstCurveControlPoint1:Landroid/graphics/Point;

.field private mFirstCurveControlPoint2:Landroid/graphics/Point;

.field private mFirstCurveEndPoint:Landroid/graphics/Point;

.field private mFirstCurveStartPoint:Landroid/graphics/Point;

.field private mNavigationBarHeight:I

.field private mNavigationBarWidth:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mSecondCurveControlPoint1:Landroid/graphics/Point;

.field private mSecondCurveControlPoint2:Landroid/graphics/Point;

.field private mSecondCurveEndPoint:Landroid/graphics/Point;

.field private mSecondCurveStartPoint:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x40

    .line 22
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->CURVE_CIRCLE_RADIUS:I

    .line 24
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    .line 25
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    .line 26
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    .line 27
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    .line 30
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    .line 32
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    .line 33
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    .line 34
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    .line 40
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x40

    .line 22
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->CURVE_CIRCLE_RADIUS:I

    .line 24
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    .line 25
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    .line 26
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    .line 27
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    .line 30
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    .line 32
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    .line 33
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    .line 34
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    .line 45
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x40

    .line 22
    iput p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->CURVE_CIRCLE_RADIUS:I

    .line 24
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    .line 25
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    .line 26
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    .line 27
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    .line 30
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    .line 32
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    .line 33
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    .line 34
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1}, Landroid/graphics/Point;-><init>()V

    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    .line 50
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 54
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    .line 55
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPaint:Landroid/graphics/Paint;

    .line 56
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 57
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f060031

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, v0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 110
    invoke-super {p0, p1}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;->onDraw(Landroid/graphics/Canvas;)V

    .line 111
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 63
    invoke-super/range {p0 .. p5}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;->onLayout(ZIIII)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 19

    move-object/from16 v0, p0

    .line 69
    invoke-super/range {p0 .. p4}, Lcom/google/android/material/bottomnavigation/BottomNavigationView;->onSizeChanged(IIII)V

    .line 72
    invoke-virtual/range {p0 .. p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->getWidth()I

    move-result v1

    iput v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    .line 73
    invoke-virtual/range {p0 .. p0}, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->getHeight()I

    move-result v1

    iput v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarHeight:I

    .line 75
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    iget v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, -0x80

    add-int/lit8 v2, v2, -0x15

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 77
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iget v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    div-int/lit8 v2, v2, 0x2

    const/16 v4, 0x50

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Point;->set(II)V

    .line 79
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iput-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    .line 80
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    iget v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/lit16 v2, v2, 0x80

    add-int/lit8 v2, v2, 0x15

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 83
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/lit8 v2, v2, 0x40

    add-int/lit8 v2, v2, 0x10

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 85
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/lit8 v2, v2, -0x80

    add-int/lit8 v2, v2, 0x40

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 87
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/lit16 v2, v2, 0x80

    add-int/lit8 v2, v2, -0x40

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveStartPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 88
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    iget-object v2, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    sub-int/2addr v2, v4

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Point;->set(II)V

    .line 90
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 91
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 92
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveStartPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 94
    iget-object v5, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v6, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v7, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v8, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveControlPoint2:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v9, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v10, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mFirstCurveEndPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v11, v1

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 98
    iget-object v12, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v13, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint1:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v14, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v15, v1

    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveControlPoint2:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    iget-object v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mSecondCurveEndPoint:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    int-to-float v4, v4

    move/from16 v16, v1

    move/from16 v17, v3

    move/from16 v18, v4

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 102
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    int-to-float v3, v3

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 103
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarWidth:I

    int-to-float v3, v3

    iget v4, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarHeight:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 104
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    iget v3, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mNavigationBarHeight:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 105
    iget-object v1, v0, Lcom/fildzah/apk/dimasakinchef/test/CustomBottomNavigationView1;->mPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    return-void
.end method
