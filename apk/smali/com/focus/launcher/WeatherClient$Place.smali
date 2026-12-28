.class final Lcom/focus/launcher/WeatherClient$Place;
.super Ljava/lang/Object;
.source "WeatherClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/focus/launcher/WeatherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Place"
.end annotation


# instance fields
.field country:Ljava/lang/String;

.field lat:D

.field lon:D

.field name:Ljava/lang/String;

.field region:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcom/focus/launcher/WeatherClient$Place;->name:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/focus/launcher/WeatherClient$Place;->region:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/focus/launcher/WeatherClient$Place;->country:Ljava/lang/String;

    return-void
.end method


# virtual methods
