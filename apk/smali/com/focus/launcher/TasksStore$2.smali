.class Lcom/focus/launcher/TasksStore$2;
.super Ljava/lang/Object;
.source "TasksStore.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/focus/launcher/TasksStore;->sorted(Landroid/content/Context;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/focus/launcher/Task;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/focus/launcher/Task;Lcom/focus/launcher/Task;)I
    .locals 2

    .line 92
    iget-wide v0, p1, Lcom/focus/launcher/Task;->completedAt:J

    iget-wide p1, p2, Lcom/focus/launcher/Task;->completedAt:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 89
    check-cast p1, Lcom/focus/launcher/Task;

    check-cast p2, Lcom/focus/launcher/Task;

    invoke-virtual {p0, p1, p2}, Lcom/focus/launcher/TasksStore$2;->compare(Lcom/focus/launcher/Task;Lcom/focus/launcher/Task;)I

    move-result p1

    return p1
.end method
