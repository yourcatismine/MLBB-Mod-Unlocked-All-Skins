.class public final Lcom/bytedance/gameprotect/GameChannel;
.super Lcom/bytedance/gameprotect/GPPacketChannel;
.source ""


# static fields
.field private static a:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/bytedance/gameprotect/GameChannel;->a:[B

    return-void
.end method

.method protected constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/bytedance/gameprotect/GPPacketChannel;-><init>()V

    invoke-direct {p0, p1}, Lcom/bytedance/gameprotect/GameChannel;->nativeInit(I)V

    return-void
.end method

.method private native nativeInit(I)V
.end method

.method private native nativeReadPacket()[B
.end method

.method private native nativeWritePacket([BII)I
.end method


# virtual methods
.method public readPacket()[B
    .locals 1

    invoke-direct {p0}, Lcom/bytedance/gameprotect/GameChannel;->nativeReadPacket()[B

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/bytedance/gameprotect/GameChannel;->a:[B

    :cond_0
    return-object v0
.end method

.method public writePacket([B)I
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v0, p1

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/bytedance/gameprotect/GameChannel;->nativeWritePacket([BII)I

    move-result p1

    return p1
.end method
