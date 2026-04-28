.class Lcom/muf/sdk/VKUserCommand$ResponseApiParser;
.super Ljava/lang/Object;
.source "VKUserCommand.java"

# interfaces
.implements Lcom/vk/api/sdk/VKApiResponseParser;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/muf/sdk/VKUserCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ResponseApiParser"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/vk/api/sdk/VKApiResponseParser<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/muf/sdk/VKUserCommand;


# direct methods
.method private constructor <init>(Lcom/muf/sdk/VKUserCommand;)V
    .locals 0

    iput-object p1, p0, Lcom/muf/sdk/VKUserCommand$ResponseApiParser;->this$0:Lcom/muf/sdk/VKUserCommand;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/muf/sdk/VKUserCommand;Lcom/muf/sdk/VKUserCommand$ResponseApiParser;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/muf/sdk/VKUserCommand$ResponseApiParser;-><init>(Lcom/muf/sdk/VKUserCommand;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic parse(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/vk/api/sdk/exceptions/VKApiException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/muf/sdk/VKUserCommand$ResponseApiParser;->parse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public parse(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method
