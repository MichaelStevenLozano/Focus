.class public Lcom/focus/launcher/FocusApp;
.super Landroid/app/Application;
.source "FocusApp.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Focus"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 13
    invoke-static {p1}, Lcom/focus/launcher/LocaleHelper;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    .line 14
    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 18
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 19
    invoke-static {}, Lcom/focus/launcher/ShizukuShell;->init()V

    .line 20
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 21
    new-instance v1, Lcom/focus/launcher/FocusApp$1;

    invoke-direct {v1, p0, v0}, Lcom/focus/launcher/FocusApp$1;-><init>(Lcom/focus/launcher/FocusApp;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 33
    return-void
.end method
