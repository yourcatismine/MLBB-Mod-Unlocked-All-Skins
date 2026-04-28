.class public Lcom/bytedance/monitor/util/unsafe/b;
.super Ljava/lang/Object;
.source "UnsafeProxy.java"


# static fields
.field private static a:Lcom/bytedance/monitor/util/unsafe/a;

.field private static b:Ljava/lang/Class;

.field private static c:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/bytedance/monitor/util/unsafe/a;->getInstance()Lcom/bytedance/monitor/util/unsafe/a;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    const-string v0, "sun.misc.Unsafe"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/util/unsafe/b;->b:Ljava/lang/Class;

    sget-object v1, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    invoke-virtual {v1, v0}, Lcom/bytedance/monitor/util/unsafe/a;->getUnsafe(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/bytedance/monitor/util/unsafe/b;->c:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static objectFieldOffset(Ljava/lang/reflect/Field;)J
    .locals 6

    sget-object v0, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    sget-object v1, Lcom/bytedance/monitor/util/unsafe/b;->b:Ljava/lang/Class;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/reflect/Field;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "objectFieldOffset"

    invoke-virtual {v0, v1, v4, v3}, Lcom/bytedance/monitor/util/unsafe/a;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    sget-object v3, Lcom/bytedance/monitor/util/unsafe/b;->c:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    invoke-virtual {v1, v0, v3, v2}, Lcom/bytedance/monitor/util/unsafe/a;->invokeMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method

.method public static putObject(Ljava/lang/Object;JLjava/lang/Object;)J
    .locals 8

    sget-object v0, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    sget-object v1, Lcom/bytedance/monitor/util/unsafe/b;->b:Ljava/lang/Class;

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-class v4, Ljava/lang/Object;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-string v4, "putObject"

    invoke-virtual {v0, v1, v4, v3}, Lcom/bytedance/monitor/util/unsafe/a;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Lcom/bytedance/monitor/util/unsafe/b;->a:Lcom/bytedance/monitor/util/unsafe/a;

    sget-object v3, Lcom/bytedance/monitor/util/unsafe/b;->c:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v2, v6

    aput-object p3, v2, v7

    invoke-virtual {v1, v0, v3, v2}, Lcom/bytedance/monitor/util/unsafe/a;->invokeMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 p0, 0x0

    goto :goto_0

    :cond_0
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    :goto_0
    return-wide p0
.end method
