.class public final synthetic Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    iput-boolean p2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$0:Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;

    iget-boolean v1, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/ttnet/gsdk/net/impl/GameSdkMnaServiceImpl;->lambda$onFinished$0(Lcom/ttnet/gsdk/net/impl/GameSdkMnaService$ICallback;ZLjava/lang/String;)V

    return-void
.end method
