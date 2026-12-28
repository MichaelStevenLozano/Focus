.class public final Lcom/focus/launcher/ToolsRegistry;
.super Ljava/lang/Object;
.source "ToolsRegistry.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    return-void
.end method

.method public static available()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/focus/launcher/Tool;",
            ">;"
        }
    .end annotation

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 15
    new-instance v1, Lcom/focus/launcher/TasksTool;

    invoke-direct {v1}, Lcom/focus/launcher/TasksTool;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    new-instance v1, Lcom/focus/launcher/WidgetsTool;

    invoke-direct {v1}, Lcom/focus/launcher/WidgetsTool;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 17
    return-object v0
.end method

.method public static byId(Ljava/lang/String;)Lcom/focus/launcher/Tool;
    .locals 3

    .line 21
    invoke-static {}, Lcom/focus/launcher/ToolsRegistry;->available()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/focus/launcher/Tool;

    .line 22
    invoke-interface {v1}, Lcom/focus/launcher/Tool;->id()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 23
    return-object v1

    .line 25
    :cond_0
    goto :goto_0

    .line 26
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

