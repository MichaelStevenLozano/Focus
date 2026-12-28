.class Lcom/focus/launcher/TasksCardView$6;
.super Ljava/lang/Object;
.source "TasksCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TasksCardView;->changedCallback()Ljava/lang/Runnable;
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

    .line 87
    iput-object p1, p0, Lcom/focus/launcher/TasksCardView$6;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/focus/launcher/TasksCardView$6;->this$0:Lcom/focus/launcher/TasksCardView;

    invoke-static {v0}, Lcom/focus/launcher/TasksCardView;->access$100(Lcom/focus/launcher/TasksCardView;)V

    .line 91
    return-void
.end method
