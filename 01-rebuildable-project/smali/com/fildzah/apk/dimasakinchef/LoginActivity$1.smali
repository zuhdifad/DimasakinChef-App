.class Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fildzah/apk/dimasakinchef/LoginActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;


# direct methods
.method constructor <init>(Lcom/fildzah/apk/dimasakinchef/LoginActivity;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 90
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    invoke-virtual {p1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->CheckEditTextIsEmptyOrNot()V

    .line 91
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->alert:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 92
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->EmailHolder:Ljava/lang/String;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->PasswordHolder:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->access$000(Lcom/fildzah/apk/dimasakinchef/LoginActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->CheckEditText:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object p1, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->alert:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 94
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v0, p1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->EmailHolder:Ljava/lang/String;

    iget-object v1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    iget-object v1, v1, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->PasswordHolder:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/fildzah/apk/dimasakinchef/LoginActivity;->UserLoginFunction(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 97
    :cond_1
    iget-object p1, p0, Lcom/fildzah/apk/dimasakinchef/LoginActivity$1;->this$0:Lcom/fildzah/apk/dimasakinchef/LoginActivity;

    const/4 v0, 0x1

    const-string v1, "Please fill all form fields."

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
