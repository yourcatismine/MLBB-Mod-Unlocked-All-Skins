.class public Lcom/bytedance/crash/Ensure;
.super Ljava/lang/Object;
.source "Ensure.java"


# static fields
.field public static final ENSURE_FALSE:Ljava/lang/String; = "EnsureFalse"

.field public static final ENSURE_NOT_EMPTY:Ljava/lang/String; = "EnsureNotEmpty"

.field public static final ENSURE_NOT_NULL:Ljava/lang/String; = "EnsureNotNull"

.field public static final ENSURE_NOT_REACH_HERE:Ljava/lang/String; = "EnsureNotReachHere"

.field public static final ENSURE_TRUE:Ljava/lang/String; = "EnsureTrue"

.field private static final a:Lcom/bytedance/crash/EnsureImpl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/bytedance/crash/EnsureImpl;

    invoke-direct {v0}, Lcom/bytedance/crash/EnsureImpl;-><init>()V

    sput-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->a(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static ensureFalse(Z)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureFalse(Z)Z

    move-result p0

    return p0
.end method

.method public static ensureFalse(ZLjava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureFalse(ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/crash/EnsureImpl;->ensureFalse(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public static ensureNativeStack(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/bytedance/crash/upload/i;->reportNativeException(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static ensureNotEmpty(Ljava/util/Collection;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotEmpty(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotNull(Ljava/lang/Object;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotNull(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotNull(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureNotReachHere()V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere()V

    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;)V

    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;)V

    return-void
.end method

.method public static ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static ensureNotReachHereWithLogType(Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p1, p2, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureNotReachHere(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static ensureTrue(Z)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0}, Lcom/bytedance/crash/EnsureImpl;->ensureTrue(Z)Z

    move-result p0

    return p0
.end method

.method public static ensureTrue(ZLjava/lang/String;)Z
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/crash/EnsureImpl;->ensureTrue(ZLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    invoke-virtual {v0, p0, p1, p2}, Lcom/bytedance/crash/EnsureImpl;->ensureTrue(ZLjava/lang/String;Ljava/util/Map;)Z

    move-result p0

    return p0
.end method

.method public static getInstance()Lcom/bytedance/crash/EnsureImpl;
    .locals 1

    sget-object v0, Lcom/bytedance/crash/Ensure;->a:Lcom/bytedance/crash/EnsureImpl;

    return-object v0
.end method
