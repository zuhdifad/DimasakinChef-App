.class Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;
.super Ljava/lang/Object;
.source "ListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->onBindViewHolder(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$ListHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

.field final synthetic val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iput-object p2, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 150
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    const-class v1, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/UpdateActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 151
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;->val$model:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;

    invoke-virtual {v0}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/modelpesan;->getId()I

    move-result v0

    const-string v1, "ID"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 152
    iget-object v0, p0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter$2;->this$1:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;

    iget-object v0, v0, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity$ListAdapter;->this$0:Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;

    invoke-virtual {v0, p1}, Lcom/fildzah/apk/dimasakinchef/Dummyapps/CRUD/ListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
