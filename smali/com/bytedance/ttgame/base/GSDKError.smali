.class public Lcom/bytedance/ttgame/base/GSDKError;
.super Ljava/lang/Object;
.source "GSDKError.java"


# instance fields
.field private additionalInfo:Ljava/lang/String;

.field private code:I

.field private extraErrorCode:I

.field private extraErrorMessage:Ljava/lang/String;

.field private message:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/ttgame/base/GSDKError;->code:I

    iput-object p2, p0, Lcom/bytedance/ttgame/base/GSDKError;->message:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorMessage:Ljava/lang/String;

    iput-object p1, p0, Lcom/bytedance/ttgame/base/GSDKError;->additionalInfo:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/bytedance/ttgame/base/GSDKError;-><init>(ILjava/lang/String;)V

    iput p3, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorCode:I

    iput-object p4, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorMessage:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/bytedance/ttgame/base/GSDKError;->code:I

    iput-object p2, p0, Lcom/bytedance/ttgame/base/GSDKError;->message:Ljava/lang/String;

    iput p3, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorCode:I

    iput-object p4, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorMessage:Ljava/lang/String;

    iput-object p5, p0, Lcom/bytedance/ttgame/base/GSDKError;->additionalInfo:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAdditionalInfo()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->additionalInfo:Ljava/lang/String;

    return-object v0
.end method

.method public getCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->code:I

    return v0
.end method

.method public getExtraErrorCode()I
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorCode:I

    return v0
.end method

.method public getExtraErrorMessage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->message:Ljava/lang/String;

    return-object v0
.end method

.method public isSuccess()Z
    .locals 1

    iget v0, p0, Lcom/bytedance/ttgame/base/GSDKError;->code:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GSDKError{errorCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/ttgame/base/GSDKError;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", errorMessage=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/ttgame/base/GSDKError;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', extraError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", extraMessage=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/ttgame/base/GSDKError;->extraErrorMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', additionalInfo=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/bytedance/ttgame/base/GSDKError;->additionalInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
