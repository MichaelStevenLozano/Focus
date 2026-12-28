.class public final synthetic Lcom/focus/launcher/WidgetsTool$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetsTool;"
    method = "lambda$onHostChanged$0"
    proto = "(Lcom/focus/launcher/WidgetsTool;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetsTool;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetsTool;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetsTool$0;->f$0:Lcom/focus/launcher/WidgetsTool;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetsTool$0;->f$0:Lcom/focus/launcher/WidgetsTool;

    invoke-static {v0}, Lcom/focus/launcher/WidgetsTool;->lambda$onHostChanged$0(Lcom/focus/launcher/WidgetsTool;)V

    return-void
.end method
