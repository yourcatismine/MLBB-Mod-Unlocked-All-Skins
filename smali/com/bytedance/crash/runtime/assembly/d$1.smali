.class Lcom/bytedance/crash/runtime/assembly/d$1;
.super Lcom/bytedance/crash/runtime/assembly/b;
.source "CrashContextAssembly.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/assembly/d;->a(Lcom/bytedance/crash/CrashType;)Lcom/bytedance/crash/runtime/assembly/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic f:Lcom/bytedance/crash/runtime/assembly/d;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/assembly/d;Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/d$1;->f:Lcom/bytedance/crash/runtime/assembly/d;

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/bytedance/crash/runtime/assembly/b;-><init>(Lcom/bytedance/crash/CrashType;Landroid/content/Context;Lcom/bytedance/crash/runtime/assembly/a;Lcom/bytedance/crash/runtime/assembly/BatteryWatcher;)V

    return-void
.end method
