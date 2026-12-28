.class Lcom/focus/launcher/PinActivity$3;
.super Ljava/lang/Object;
.source "PinActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/PinActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/PinActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/PinActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/focus/launcher/PinActivity$3;->this$0:Lcom/focus/launcher/PinActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 89
    const/4 p1, 0x6

    if-eq p2, p1, :cond_1

    const/4 p1, 0x5

    if-ne p2, p1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    const/4 p1, 0x0

    return p1

    .line 90
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/focus/launcher/PinActivity$3;->this$0:Lcom/focus/launcher/PinActivity;

    invoke-static {p1}, Lcom/focus/launcher/PinActivity;->access$000(Lcom/focus/launcher/PinActivity;)V

    .line 91
    const/4 p1, 0x1

    return p1
.end method
