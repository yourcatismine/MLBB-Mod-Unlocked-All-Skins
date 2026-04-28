.class Lcom/muf/sdk/gsdk/crash/GPM$7;
.super Ljava/lang/Object;
.source "GPM.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/muf/sdk/gsdk/crash/GPM;->SetScriptStackCallback(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$callback:Lcom/bytedance/ttgame/module/crash/IScriptCallback;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/gsdk/crash/GPM$7;->val$callback:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/bytedance/ttgame/module/crash/CrashService;->getInstance()Lcom/bytedance/ttgame/module/crash/CrashService;

    move-result-object v0

    iget-object v1, p0, Lcom/muf/sdk/gsdk/crash/GPM$7;->val$callback:Lcom/bytedance/ttgame/module/crash/IScriptCallback;

    invoke-virtual {v0, v1}, Lcom/bytedance/ttgame/module/crash/CrashService;->setScriptStackCallback(Lcom/bytedance/ttgame/module/crash/IScriptCallback;)V

    return-void
.end method
