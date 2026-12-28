.class Lcom/focus/launcher/TasksCardView$1;
.super Ljava/lang/Object;
.source "TasksCardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 33
    iput-object p1, p0, Lcom/focus/launcher/TasksCardView$1;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/focus/launcher/TasksCardView$1;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-static {p1}, Lcom/focus/launcher/TasksCardView;->access$000(Lcom/focus/launcher/TasksCardView;)V

    .line 37
    return-void
.end method
