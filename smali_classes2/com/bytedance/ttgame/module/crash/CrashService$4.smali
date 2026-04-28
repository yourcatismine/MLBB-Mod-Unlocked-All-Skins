.class Lcom/bytedance/ttgame/module/crash/CrashService$4;
.super Ljava/lang/Object;
.source "CrashService.java"

# interfaces
.implements Lcom/bytedance/crash/ICrashFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/ttgame/module/crash/CrashService;->init(Landroid/app/Application;Lcom/bytedance/ttgame/module/crash/CrashInitConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/ttgame/module/crash/CrashService;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/CrashService;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$4;->a:Lcom/bytedance/ttgame/module/crash/CrashService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onJavaCrashFilter(Ljava/lang/Throwable;Ljava/lang/Thread;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onNativeCrashFilter(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
