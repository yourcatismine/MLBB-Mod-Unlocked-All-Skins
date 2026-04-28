.class Lcom/bytedance/crash/Npth$1$1;
.super Ljava/lang/Object;
.source "Npth.java"

# interfaces
.implements Lcom/bytedance/crash/AttachUserData;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/crash/Npth$1;->a(Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/crash/NpthApi$CustomDataCallback;

.field final synthetic b:Lcom/bytedance/crash/Npth$1;


# direct methods
.method constructor <init>(Lcom/bytedance/crash/Npth$1;Lcom/bytedance/crash/NpthApi$CustomDataCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/crash/Npth$1$1;->b:Lcom/bytedance/crash/Npth$1;

    iput-object p2, p0, Lcom/bytedance/crash/Npth$1$1;->a:Lcom/bytedance/crash/NpthApi$CustomDataCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getUserData(Lcom/bytedance/crash/CrashType;)Ljava/util/Map;
    .locals 0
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

    iget-object p1, p0, Lcom/bytedance/crash/Npth$1$1;->a:Lcom/bytedance/crash/NpthApi$CustomDataCallback;

    invoke-interface {p1}, Lcom/bytedance/crash/NpthApi$CustomDataCallback;->getData()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method
