.class public final synthetic Lrikka/shizuku/Shizuku$7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lrikka/shizuku/Shizuku;"
    method = "lambda$removeRequestPermissionResultListener$3"
    proto = "(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;Lrikka/shizuku/Shizuku$ListenerHolder;)Z"
.end annotation


# instance fields
.field public final synthetic f$0:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;


# direct methods
.method public synthetic constructor <init>(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrikka/shizuku/Shizuku$7;->f$0:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lrikka/shizuku/Shizuku$7;->f$0:Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;

    check-cast p1, Lrikka/shizuku/Shizuku$ListenerHolder;

    invoke-static {v0, p1}, Lrikka/shizuku/Shizuku;->lambda$removeRequestPermissionResultListener$3(Lrikka/shizuku/Shizuku$OnRequestPermissionResultListener;Lrikka/shizuku/Shizuku$ListenerHolder;)Z

    move-result p1

    return p1
.end method
