.class Lcom/focus/launcher/TasksCardView$2;
.super Ljava/lang/Object;
.source "TasksCardView.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TasksCardView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/focus/launcher/TasksCardView;


# direct methods
.method constructor <init>(Lcom/focus/launcher/TasksCardView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/focus/launcher/TasksCardView$2;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 42
    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 43
    iget-object p1, p0, Lcom/focus/launcher/TasksCardView$2;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-static {p1}, Lcom/focus/launcher/TasksCardView;->access$000(Lcom/focus/launcher/TasksCardView;)V

    .line 44
    const/4 p1, 0x1

    return p1

    .line 46
    :cond_0
    const/4 p1, 0x0

    return p1
.end method
