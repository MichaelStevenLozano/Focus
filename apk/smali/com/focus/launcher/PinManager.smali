.class public final Lcom/focus/launcher/PinManager;
.super Ljava/lang/Object;
.source "PinManager.java"


# static fields
.field private static final ITERATIONS:I = 0x1d4c0

.field private static final KEY_LENGTH:I = 0x100

.field private static final LOCKOUT_MS:J = 0x7530L

.field private static final MAX_ATTEMPTS:I = 0x5

.field public static final RESULT_LOCKED:I = 0x2

.field public static final RESULT_OK:I = 0x0

.field public static final RESULT_WRONG:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method public static clearPin(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->clearPinData(Landroid/content/Context;)V

    .line 41
    return-void
.end method

.method private static derive(Ljava/lang/String;[B)[B
    .locals 3

    .line 83
    :try_start_0
    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const v1, 0x1d4c0

    const/16 v2, 0x100

    invoke-direct {v0, p0, p1, v1, v2}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    .line 84
    const-string p0, "PBKDF2WithHmacSHA256"

    invoke-static {p0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-interface {p0}, Ljavax/crypto/SecretKey;->getEncoded()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 85
    :catch_0
    move-exception p0

    .line 86
    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method public static hasPin(Landroid/content/Context;)Z
    .locals 1

    .line 27
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinSalt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static hasPassword(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/focus/launcher/PinManager;->hasPin(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/focus/launcher/Prefs;->passwordMigrated(Landroid/content/Context;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static lockRemainingMs(Landroid/content/Context;)J
    .locals 4

    .line 44
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinLockUntil(Landroid/content/Context;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 45
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    move-wide v0, v2

    :goto_0
    return-wide v0
.end method

.method public static setPin(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 31
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 32
    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 33
    invoke-static {p1, v0}, Lcom/focus/launcher/PinManager;->derive(Ljava/lang/String;[B)[B

    move-result-object p1

    .line 34
    const/4 v1, 0x2

    invoke-static {p1, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/focus/launcher/Prefs;->setPinData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->setPinFails(Landroid/content/Context;I)V

    .line 36
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Prefs;->setPinLockUntil(Landroid/content/Context;J)V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/focus/launcher/Prefs;->setPasswordMigrated(Landroid/content/Context;Z)V

    .line 37
    return-void
.end method

.method public static verify(Landroid/content/Context;Ljava/lang/String;)I
    .locals 7

    .line 49
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinHash(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinSalt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 51
    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-static {p0}, Lcom/focus/launcher/PinManager;->lockRemainingMs(Landroid/content/Context;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x2

    if-lez v3, :cond_1

    .line 55
    return v4

    .line 60
    :cond_1
    :try_start_0
    invoke-static {v1, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 61
    invoke-static {v0, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    nop

    .line 65
    invoke-static {p1, v1}, Lcom/focus/launcher/PinManager;->derive(Ljava/lang/String;[B)[B

    move-result-object p1

    .line 66
    invoke-static {v0, p1}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 67
    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setPinFails(Landroid/content/Context;I)V

    .line 68
    invoke-static {p0, v5, v6}, Lcom/focus/launcher/Prefs;->setPinLockUntil(Landroid/content/Context;J)V

    .line 69
    return v0

    .line 71
    :cond_2
    invoke-static {p0}, Lcom/focus/launcher/Prefs;->pinFails(Landroid/content/Context;)I

    move-result p1

    add-int/2addr p1, v2

    .line 72
    const/4 v1, 0x5

    if-lt p1, v1, :cond_3

    .line 73
    invoke-static {p0, v0}, Lcom/focus/launcher/Prefs;->setPinFails(Landroid/content/Context;I)V

    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    invoke-static {p0, v0, v1}, Lcom/focus/launcher/Prefs;->setPinLockUntil(Landroid/content/Context;J)V

    .line 75
    return v4

    .line 77
    :cond_3
    invoke-static {p0, p1}, Lcom/focus/launcher/Prefs;->setPinFails(Landroid/content/Context;I)V

    .line 78
    return v2

    .line 62
    :catch_0
    move-exception p0

    .line 63
    return v2

    .line 52
    :cond_4
    :goto_0
    return v2
.end method
