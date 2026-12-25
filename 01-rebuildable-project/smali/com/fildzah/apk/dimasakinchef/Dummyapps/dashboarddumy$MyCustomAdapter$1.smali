.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$1;
.super Ljava/lang/Object;
.source "dashboarddumy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter$1;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 340
    check-cast p1, Landroid/widget/CheckBox;

    .line 341
    invoke-virtual {p1}, Landroid/widget/CheckBox;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    .line 346
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;->setSelected(Z)V

    return-void
.end method
