.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;
.super Ljava/lang/Object;
.source "dashboarddumy.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private displayListView()V
    .locals 6

    .line 213
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 214
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bawang Merah"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 215
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bawang Putih"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 217
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 218
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Cabai Merah"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 219
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 220
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bumbu Dapur"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 221
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bumbu Penyedap"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 223
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 224
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Kangkung"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 225
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 226
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Kentang"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 227
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Wortel"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 229
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Buncis"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 231
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Kacang Panjang"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 233
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Kembang Kol"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 235
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 236
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bayam"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 237
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Toge"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 239
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Brokoli"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 241
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Jagung"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 243
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bihun"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 245
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Tepung"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 247
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Tongkol"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 249
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Tempe"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 251
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 252
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Telur"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 253
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 254
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Tahu"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 255
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Ayam"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 257
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 258
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Daging Sapi"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 259
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 260
    new-instance v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;

    const-string v2, " Bebek"

    invoke-direct {v1, v2, v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Country;-><init>(Ljava/lang/String;Z)V

    .line 261
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 264
    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    new-instance v2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    iget-object v3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {v3}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const v5, 0x7f0d004a

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;Landroid/content/Context;ILjava/util/ArrayList;)V

    iput-object v2, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dataAdapter:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    .line 267
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->lv:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->dataAdapter:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$MyCustomAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 160
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;

    .line 162
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getHarga()I

    move-result p3

    iput p3, p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->totalpesan:I

    .line 163
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/Modelmenu;->getMenu()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->menu:Ljava/lang/String;

    .line 165
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->shMenu:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    iget-object p2, p2, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->menu:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 169
    iget-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    invoke-virtual {p2}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0d002c

    const/4 p4, 0x0

    .line 171
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 172
    iget-object p3, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;

    const p4, 0x7f0a0143

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ListView;

    iput-object p4, p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy;->lv:Landroid/widget/ListView;

    .line 173
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 174
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 176
    invoke-direct {p0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;->displayListView()V

    const p3, 0x7f0a00f7

    .line 178
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 179
    new-instance p3, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;

    invoke-direct {p3, p0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1$1;-><init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/dashboarddumy$1;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, 0x0

    .line 207
    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 208
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method
