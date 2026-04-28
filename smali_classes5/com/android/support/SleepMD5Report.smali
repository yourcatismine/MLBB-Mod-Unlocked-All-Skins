.class public Lcom/android/support/SleepMD5Report;
.super Ljava/lang/Object;
.source "SleepMD5Report.java"


# instance fields
.field private report:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 6

    .prologue
    .line 12
    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 13
    move-object v3, v0

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/android/support/SleepMD5Report;->generateMD5Hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/android/support/SleepMD5Report;->report:Ljava/lang/String;

    return-void
.end method

.method private generateMD5Hash(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .prologue
    .line 18
    move-object v0, p0

    move-object v1, p1

    :try_start_0
    const-string v7, "MD5"

    invoke-static {v7}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v7

    move-object v3, v7

    .line 19
    move-object v7, v3

    move-object v8, v1

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v7

    move-object v4, v7

    .line 20
    new-instance v7, Ljava/math/BigInteger;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    const/4 v9, 0x1

    move-object v10, v4

    invoke-direct {v8, v9, v10}, Ljava/math/BigInteger;-><init>(I[B)V

    move-object v5, v7

    .line 21
    move-object v7, v5

    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    move-object v0, v7

    .line 23
    :goto_0
    return-object v0

    .line 21
    :catch_0
    move-exception v7

    move-object v3, v7

    .line 23
    const-string v7, "Error generating MD5 hash"

    move-object v0, v7

    goto :goto_0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 32
    move-object v0, p0

    new-instance v4, Lcom/android/support/SleepMD5Report;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    const-string v6, "Sleep MD5 Report"

    invoke-direct {v5, v6}, Lcom/android/support/SleepMD5Report;-><init>(Ljava/lang/String;)V

    move-object v2, v4

    .line 33
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    move-object v5, v2

    invoke-virtual {v5}, Lcom/android/support/SleepMD5Report;->getReport()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getReport()Ljava/lang/String;
    .locals 3

    .prologue
    .line 28
    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/android/support/SleepMD5Report;->report:Ljava/lang/String;

    move-object v0, v2

    return-object v0
.end method
