.class Lcom/focus/launcher/AppLockOverlayActivity$1;
.super Ljava/lang/Object;
.source "AppLockOverlayActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/AppLockOverlayActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/AppLockOverlayActivity;


# direct methods
.method constructor <init>(Lcom/focus/launcher/AppLockOverlayActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity$1;->this$0:Lcom/focus/launcher/AppLockOverlayActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 55
    iget-object p1, p0, Lcom/focus/launcher/AppLockOverlayActivity$1;->this$0:Lcom/focus/launcher/AppLockOverlayActivity;

    invoke-static {p1}, Lcom/focus/launcher/AppLockOverlayActivity;->access$000(Lcom/focus/launcher/AppLockOverlayActivity;)V

    .line 56
    return-void
.end method
