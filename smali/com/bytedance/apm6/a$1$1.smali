.class Lcom/bytedance/apm6/a$1$1;
.super Ljava/lang/Object;
.source "Apm6.java"

# interfaces
.implements Lcom/bytedance/apm6/service/encrypt/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/apm6/a$1;->c()Lcom/bytedance/apm6/service/encrypt/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/bytedance/apm6/a$1;


# direct methods
.method constructor <init>(Lcom/bytedance/apm6/a$1;)V
    .locals 0

    iput-object p1, p0, Lcom/bytedance/apm6/a$1$1;->a:Lcom/bytedance/apm6/a$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public tryEncryptRequest(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-static {p1, p2}, Lcom/bytedance/frameworks/core/encrypt/b;->tryEncryptRequest(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
