.class Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;
.super Ljava/lang/Object;
.source "CronetDiagnosisRequestImpl.java"

# interfaces
.implements Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;


# direct methods
.method constructor <init>(Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;)V
    .locals 0

    iput-object p1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;->this$0:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNetDiagnosisRequestComplete(Lcom/ttnet/gsdk/net/impl/GameSdkDiagnosisRequest;Ljava/lang/String;)V
    .locals 0

    iget-object p1, p0, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl$CallbackImpl;->this$0:Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;

    invoke-static {p1}, Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;->access$000(Lorg/chromium/gsdk/diagnosis/CronetDiagnosisRequestImpl;)Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/bytedance/gsdk/frameworks/baselib/network/http/cronet/diagnosis/ICronetDiagnosisRequest$Callback;->onNetDiagnosisRequestComplete(Ljava/lang/String;)V

    return-void
.end method
