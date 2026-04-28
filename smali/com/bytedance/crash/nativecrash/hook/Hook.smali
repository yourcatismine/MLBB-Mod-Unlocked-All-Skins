.class public Lcom/bytedance/crash/nativecrash/hook/Hook;
.super Ljava/lang/Object;
.source "Hook.java"


# static fields
.field private static volatile a:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native doGetAddr_GOTHook_refresh()J
.end method

.method private static native doGetAddr_GOTHook_register()J
.end method

.method public static getAddr_GOTHook_refresh()J
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/hook/Hook;->a:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/hook/Hook;->doGetAddr_GOTHook_refresh()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getAddr_GOTHook_register()J
    .locals 2

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/hook/Hook;->a:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    invoke-static {}, Lcom/bytedance/crash/nativecrash/hook/Hook;->doGetAddr_GOTHook_register()J

    move-result-wide v0

    return-wide v0
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    sget-boolean v0, Lcom/bytedance/crash/nativecrash/hook/Hook;->a:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "hook"

    invoke-static {p0, v0}, Lcom/bytedance/crash/jni/b;->loadLibrary(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/bytedance/crash/nativecrash/hook/Hook;->a:Z

    return-void
.end method
