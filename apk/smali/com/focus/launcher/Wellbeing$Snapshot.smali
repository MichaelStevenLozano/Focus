.class public final Lcom/focus/launcher/Wellbeing$Snapshot;
.super Ljava/lang/Object;
.source "Wellbeing.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/Wellbeing;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final screenMs:J

.field public final unlocks:I


# direct methods
.method public constructor <init>(JI)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-wide p1, p0, Lcom/focus/launcher/Wellbeing$Snapshot;->screenMs:J

    .line 25
    iput p3, p0, Lcom/focus/launcher/Wellbeing$Snapshot;->unlocks:I

    .line 26
    return-void
.end method
