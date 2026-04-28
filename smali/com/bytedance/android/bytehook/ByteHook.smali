.class public Lcom/bytedance/android/bytehook/ByteHook;
.super Ljava/lang/Object;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/android/bytehook/ByteHook$c;,
        Lcom/bytedance/android/bytehook/ByteHook$b;,
        Lcom/bytedance/android/bytehook/ByteHook$a;
    }
.end annotation


# static fields
.field private static final defaultDebug:Z = false

.field private static final defaultLibLoader:Lcom/bytedance/android/bytehook/a; = null

.field private static final defaultMode:I

.field private static initStatus:I = 0x1

.field private static inited:Z = false

.field private static final libName:Ljava/lang/String; = "bytehook"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/bytedance/android/bytehook/ByteHook$c;->AUTOMATIC:Lcom/bytedance/android/bytehook/ByteHook$c;

    invoke-virtual {v0}, Lcom/bytedance/android/bytehook/ByteHook$c;->a()I

    move-result v0

    sput v0, Lcom/bytedance/android/bytehook/ByteHook;->defaultMode:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/bytedance/android/bytehook/a;
    .locals 1

    sget-object v0, Lcom/bytedance/android/bytehook/ByteHook;->defaultLibLoader:Lcom/bytedance/android/bytehook/a;

    return-object v0
.end method

.method static synthetic access$100()I
    .locals 1

    sget v0, Lcom/bytedance/android/bytehook/ByteHook;->defaultMode:I

    return v0
.end method

.method public static init()I
    .locals 1

    sget-boolean v0, Lcom/bytedance/android/bytehook/ByteHook;->inited:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I

    return v0

    :cond_0
    new-instance v0, Lcom/bytedance/android/bytehook/ByteHook$b;

    invoke-direct {v0}, Lcom/bytedance/android/bytehook/ByteHook$b;-><init>()V

    invoke-virtual {v0}, Lcom/bytedance/android/bytehook/ByteHook$b;->build()Lcom/bytedance/android/bytehook/ByteHook$a;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/android/bytehook/ByteHook;->init(Lcom/bytedance/android/bytehook/ByteHook$a;)I

    move-result v0

    return v0
.end method

.method public static declared-synchronized init(Lcom/bytedance/android/bytehook/ByteHook$a;)I
    .locals 3

    const-class v0, Lcom/bytedance/android/bytehook/ByteHook;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/bytedance/android/bytehook/ByteHook;->inited:Z

    if-eqz v1, :cond_0

    sget p0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    monitor-exit v0

    return p0

    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/bytedance/android/bytehook/ByteHook;->inited:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {p0}, Lcom/bytedance/android/bytehook/ByteHook$a;->getLibLoader()Lcom/bytedance/android/bytehook/a;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "bytehook"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/android/bytehook/ByteHook$a;->getLibLoader()Lcom/bytedance/android/bytehook/a;

    move-result-object v1

    const-string v2, "bytehook"

    invoke-interface {v1, v2}, Lcom/bytedance/android/bytehook/a;->loadLibrary(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    :try_start_3
    invoke-virtual {p0}, Lcom/bytedance/android/bytehook/ByteHook$a;->getMode()I

    move-result v1

    invoke-virtual {p0}, Lcom/bytedance/android/bytehook/ByteHook$a;->getDebug()Z

    move-result p0

    invoke-static {v1, p0}, Lcom/bytedance/android/bytehook/ByteHook;->nativeInit(IZ)I

    move-result p0

    sput p0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    const/16 p0, 0x65

    :try_start_4
    sput p0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I

    :goto_1
    sget p0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit v0

    return p0

    :catchall_1
    const/16 p0, 0x64

    :try_start_5
    sput p0, Lcom/bytedance/android/bytehook/ByteHook;->initStatus:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    monitor-exit v0

    return p0

    :catchall_2
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static native nativeInit(IZ)I
.end method

.method private static native nativeSetDebug(Z)V
.end method

.method public static setDebug(Z)V
    .locals 0

    invoke-static {p0}, Lcom/bytedance/android/bytehook/ByteHook;->nativeSetDebug(Z)V

    return-void
.end method
