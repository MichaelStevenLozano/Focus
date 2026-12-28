.class public final Lcom/focus/launcher/AppEntry;
.super Ljava/lang/Object;
.source "AppEntry.java"


# instance fields
.field public final activityName:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcom/focus/launcher/AppEntry;->label:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lcom/focus/launcher/AppEntry;->packageName:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcom/focus/launcher/AppEntry;->activityName:Ljava/lang/String;

    .line 13
    return-void
.end method
