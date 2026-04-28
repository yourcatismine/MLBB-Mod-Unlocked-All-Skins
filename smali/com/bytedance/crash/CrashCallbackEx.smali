.class public abstract Lcom/bytedance/crash/CrashCallbackEx;
.super Ljava/lang/Object;
.source "CrashCallbackEx.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(ILjava/lang/String;Lcom/bytedance/crash/CrashType;JJLjava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/bytedance/crash/CrashType;",
            "JJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
