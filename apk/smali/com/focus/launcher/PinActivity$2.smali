.class Lcom/focus/launcher/PinActivity$2;
.super Ljava/lang/Object;
.source "PinActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 80
    iput-object p1, p0, Lcom/focus/launcher/PinActivity$2;->this$0:Lcom/focus/launcher/PinActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 83
    iget-object p1, p0, Lcom/focus/launcher/PinActivity$2;->this$0:Lcom/focus/launcher/PinActivity;

    invoke-static {p1}, Lcom/focus/launcher/PinActivity;->access$000(Lcom/focus/launcher/PinActivity;)V

    .line 84
    return-void
.end method
