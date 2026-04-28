.class Lcom/bytedance/ttgame/module/crash/CrashService$1;
.super Ljava/lang/Object;
.source "CrashService.java"

# interfaces
.implements Lcom/bytedance/crash/AttachUserData;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/ttgame/module/crash/CrashService;->addUserDataWhenCrash(Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;Lcom/bytedance/crash/CrashType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;

.field final synthetic b:Lcom/bytedance/ttgame/module/crash/CrashService;


# direct methods
.method constructor <init>(Lcom/bytedance/ttgame/module/crash/CrashService;Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/ttgame/module/crash/CrashService$1;->b:Lcom/bytedance/ttgame/module/crash/CrashService;

    iput-object p2, p0, Lcom/bytedance/ttgame/module/crash/CrashService$1;->a:Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/crash/CrashType;",
            ")",
            "Ljava/util/Map<",
            "+",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/bytedance/ttgame/module/crash/CrashService$1;->a:Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/bytedance/ttgame/module/crash/OnCrashAttachUserDataListener;->getAttachUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
