.class public final synthetic Lcom/focus/launcher/WidgetLongPressLayout$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/focus/launcher/WidgetLongPressLayout;"
    method = "fireLongPress"
    proto = "()V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/focus/launcher/WidgetLongPressLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/focus/launcher/WidgetLongPressLayout;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/focus/launcher/WidgetLongPressLayout$0;->f$0:Lcom/focus/launcher/WidgetLongPressLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/focus/launcher/WidgetLongPressLayout$0;->f$0:Lcom/focus/launcher/WidgetLongPressLayout;

    invoke-static {v0}, Lcom/focus/launcher/WidgetLongPressLayout;->$r8$lambda$3zz7nDbpoz_uRYlOARxj9LzrioE(Lcom/focus/launcher/WidgetLongPressLayout;)V

    return-void
.end method
