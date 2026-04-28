.class Lcom/bytedance/crash/runtime/assembly/a$1;
.super Ljava/lang/Object;
.source "ActivityDataManager.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/runtime/assembly/a;-><init>(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lorg/json/JSONArray;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/runtime/assembly/a;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/runtime/assembly/a;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/runtime/assembly/a$1;->a:Lcom/bytedance/crash/runtime/assembly/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/bytedance/crash/runtime/assembly/a$1;->call()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/json/JSONArray;
    .locals 1

    invoke-static {}, Lcom/bytedance/crash/runtime/assembly/a;->getInstance()Lcom/bytedance/crash/runtime/assembly/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/crash/runtime/assembly/a;->getActivityLife()Lorg/json/JSONArray;

    move-result-object v0

    return-object v0
.end method
