.class public Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;
.super Ljava/lang/Object;
.source "FLVTool.java"

# interfaces
.implements Lorg/jcodec/containers/flv/FLVTool$PacketProcessorFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# static fields
.field private static final FLAG_CHECK:Lorg/jcodec/common/tools/MainUtils$Flag;

.field private static final FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string v1, "check"

    const-string v2, "Check sanity and report errors only, no packet dump will be generated."

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_CHECK:Lorg/jcodec/common/tools/MainUtils$Flag;

    new-instance v0, Lorg/jcodec/common/tools/MainUtils$Flag;

    const-string/jumbo v1, "stream"

    const-string v2, "Stream selector, can be one of: [\'video\', \'audio\', \'script\']."

    invoke-direct {v0, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Flag;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFlags()[Lorg/jcodec/common/tools/MainUtils$Flag;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v1, 0x0

    sget-object v2, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_CHECK:Lorg/jcodec/common/tools/MainUtils$Flag;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public newPacketProcessor(Lorg/jcodec/common/tools/MainUtils$Cmd;)Lorg/jcodec/containers/flv/FLVTool$PacketProcessor;
    .locals 5

    new-instance v0, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;

    sget-object v1, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_CHECK:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getBooleanFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    sget-object v2, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor$Factory;->FLAG_STREAM:Lorg/jcodec/common/tools/MainUtils$Flag;

    const/4 v3, 0x0

    const-class v4, Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-virtual {p1, v2, v3, v4}, Lorg/jcodec/common/tools/MainUtils$Cmd;->getEnumFlagD(Lorg/jcodec/common/tools/MainUtils$Flag;Ljava/lang/Enum;Ljava/lang/Class;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lorg/jcodec/containers/flv/FLVTag$Type;

    invoke-direct {v0, v1, p1}, Lorg/jcodec/containers/flv/FLVTool$InfoPacketProcessor;-><init>(ZLorg/jcodec/containers/flv/FLVTag$Type;)V

    return-object v0
.end method
