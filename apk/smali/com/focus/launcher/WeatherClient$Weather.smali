.class final Lcom/focus/launcher/WeatherClient$Weather;
.super Ljava/lang/Object;
.source "WeatherClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WeatherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Weather"
.end annotation


# instance fields
.field code:I

.field day:Z

.field feels:D

.field max:D

.field min:D

.field temp:D


# direct methods
.method constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
