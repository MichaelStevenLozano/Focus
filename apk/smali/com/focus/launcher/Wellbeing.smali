.class public final Lcom/focus/launcher/Wellbeing;
.super Ljava/lang/Object;
.source "Wellbeing.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/focus/launcher/Wellbeing$Snapshot;
    }
.end annotation


# static fields
.field public static final STATUS_ALLOWED:I = 0x0

.field public static final STATUS_DEFAULT:I = 0x2

.field public static final STATUS_DENIED:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static formatDuration(Landroid/content/Context;J)Ljava/lang/String;
    .locals 7

    .line 134
    const-wide/32 v0, 0xea60

    div-long/2addr p1, v0

    .line 135
    const-wide/16 v0, 0x3c

    div-long v2, p1, v0

    .line 136
    rem-long v0, p1, v0

    .line 137
    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 138
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0900a0

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :cond_0
    cmp-long v0, p1, v4

    if-lez v0, :cond_1

    .line 141
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0900a1

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 143
    :cond_1
    const p1, 0x7f0900a2

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatUnlocks(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0a0002

    invoke-virtual {p0, v1, p1, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasPermission(Landroid/content/Context;)Z
    .locals 0

    .line 84
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->permissionStatus(Landroid/content/Context;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isDeclared(Landroid/content/Context;)Z
    .locals 5

    .line 34
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x1000

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 35
    iget-object v1, p0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez v1, :cond_0

    .line 36
    return v0

    .line 38
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 39
    const-string v4, "android.permission.PACKAGE_USAGE_STATS"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_1

    .line 40
    const/4 p0, 0x1

    return p0

    .line 38
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 44
    :cond_2
    goto :goto_1

    .line 43
    :catch_0
    move-exception p0

    .line 45
    :goto_1
    return v0
.end method

.method public static load(Landroid/content/Context;)Lcom/focus/launcher/Wellbeing$Snapshot;
    .locals 17

    .line 89
    invoke-static/range {p0 .. p0}, Lcom/focus/launcher/Wellbeing;->hasPermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 90
    return-object v1

    .line 93
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 94
    const/16 v2, 0xb

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 95
    const/16 v2, 0xc

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 96
    const/16 v2, 0xd

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 97
    const/16 v2, 0xe

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->set(II)V

    .line 98
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    .line 99
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 101
    const-string v0, "usagestats"

    .line 102
    move-object/from16 v2, p0

    invoke-virtual {v2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    .line 103
    if-nez v0, :cond_1

    .line 104
    return-object v1

    .line 106
    :cond_1
    nop

    .line 107
    nop

    .line 108
    nop

    .line 109
    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v0

    .line 110
    new-instance v2, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v2}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    const-wide/16 v4, -0x1

    const-wide/16 v8, 0x0

    move-wide v12, v4

    move-wide v10, v8

    .line 111
    :goto_0
    if-eqz v0, :cond_6

    invoke-virtual {v0, v2}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 112
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v14

    .line 113
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v16, v1

    const/16 v1, 0x1c

    if-lt v15, v1, :cond_2

    const/16 v15, 0xf

    if-ne v14, v15, :cond_2

    .line 114
    :try_start_1
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v12

    goto :goto_1

    .line 115
    :cond_2
    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v15, v1, :cond_4

    const/16 v1, 0x10

    if-ne v14, v1, :cond_4

    .line 116
    cmp-long v1, v12, v8

    if-lez v1, :cond_3

    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v14

    cmp-long v1, v14, v12

    if-lez v1, :cond_3

    .line 117
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getTimeStamp()J

    move-result-wide v14

    sub-long/2addr v14, v12

    add-long/2addr v10, v14

    .line 119
    :cond_3
    move-wide v12, v4

    goto :goto_1

    .line 120
    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x1d

    if-lt v1, v15, :cond_5

    const/16 v1, 0x12

    if-ne v14, v1, :cond_5

    .line 121
    add-int/lit8 v3, v3, 0x1

    .line 123
    :cond_5
    :goto_1
    move-object/from16 v1, v16

    goto :goto_0

    .line 111
    :cond_6
    move-object/from16 v16, v1

    .line 124
    cmp-long v0, v12, v8

    if-lez v0, :cond_7

    .line 125
    sub-long/2addr v6, v12

    add-long/2addr v10, v6

    .line 127
    :cond_7
    new-instance v0, Lcom/focus/launcher/Wellbeing$Snapshot;

    invoke-direct {v0, v10, v11, v3}, Lcom/focus/launcher/Wellbeing$Snapshot;-><init>(JI)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 128
    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    move-object/from16 v16, v1

    .line 129
    :goto_2
    return-object v16
.end method

.method public static permissionStatus(Landroid/content/Context;)I
    .locals 5

    .line 50
    const/4 v0, 0x2

    :try_start_0
    const-string v1, "appops"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AppOpsManager;

    .line 51
    if-nez v1, :cond_0

    .line 52
    return v0

    .line 55
    :cond_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v3, 0x1d

    const-string v4, "android:get_usage_stats"

    if-lt v2, v3, :cond_1

    .line 56
    :try_start_1
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v4, v2, p0}, Landroid/app/AppOpsManager;->unsafeCheckOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0

    goto :goto_0

    .line 58
    :cond_1
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v4, v2, p0}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 60
    :goto_0
    if-nez p0, :cond_2

    .line 61
    const/4 p0, 0x0

    return p0

    .line 63
    :cond_2
    const/4 v1, 0x1

    if-eq p0, v1, :cond_4

    if-ne p0, v0, :cond_3

    goto :goto_1

    .line 66
    :cond_3
    return v0

    .line 64
    :cond_4
    :goto_1
    return v1

    .line 67
    :catch_0
    move-exception p0

    .line 68
    return v0
.end method

.method public static permissionStatusName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 73
    invoke-static {p0}, Lcom/focus/launcher/Wellbeing;->permissionStatus(Landroid/content/Context;)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 79
    const v0, 0x7f0900a6

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 77
    :pswitch_0
    const v0, 0x7f0900a5

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 75
    :pswitch_1
    const v0, 0x7f0900a4

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static summary(Landroid/content/Context;Lcom/focus/launcher/Wellbeing$Snapshot;)Ljava/lang/String;
    .locals 2

    .line 151
    if-nez p1, :cond_0

    .line 152
    const/4 p0, 0x0

    return-object p0

    .line 154
    :cond_0
    iget-wide v0, p1, Lcom/focus/launcher/Wellbeing$Snapshot;->screenMs:J

    .line 155
    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Wellbeing;->formatDuration(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    iget p1, p1, Lcom/focus/launcher/Wellbeing$Snapshot;->unlocks:I

    invoke-static {p0, p1}, Lcom/focus/launcher/Wellbeing;->formatUnlocks(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 154
    const v0, 0x7f0900a3

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
