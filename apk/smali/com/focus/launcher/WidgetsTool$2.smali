.class Lcom/focus/launcher/WidgetsTool$2;
.super Ljava/lang/Object;
.source "WidgetsTool.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/WidgetsTool;->onSeek(Landroid/widget/SeekBar;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/WidgetsTool;

.field final synthetic val$callback:Lcom/focus/launcher/WidgetsTool$ProgressCallback;


# direct methods
.method constructor <init>(Lcom/focus/launcher/WidgetsTool;Lcom/focus/launcher/WidgetsTool$ProgressCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1005
    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$2;->this$0:Lcom/focus/launcher/WidgetsTool;

    iput-object p2, p0, Lcom/focus/launcher/WidgetsTool$2;->val$callback:Lcom/focus/launcher/WidgetsTool$ProgressCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 1008
    iget-object p1, p0, Lcom/focus/launcher/WidgetsTool$2;->val$callback:Lcom/focus/launcher/WidgetsTool$ProgressCallback;

    invoke-interface {p1, p2, p3}, Lcom/focus/launcher/WidgetsTool$ProgressCallback;->onProgress(IZ)V

    .line 1009
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1013
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 1017
    return-void
.end method
