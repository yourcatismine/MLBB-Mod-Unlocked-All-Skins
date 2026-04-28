.class public abstract Lcom/bytedance/gameprotect/GPPacketChannel;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final MAX_PACKET_SIZE:I = 0xa24

.field private static sInstance:Lcom/bytedance/gameprotect/GPPacketChannel;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized open()Lcom/bytedance/gameprotect/GPPacketChannel;
    .locals 3

    const-class v0, Lcom/bytedance/gameprotect/GPPacketChannel;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/bytedance/gameprotect/GPPacketChannel;->sInstance:Lcom/bytedance/gameprotect/GPPacketChannel;

    if-nez v1, :cond_0

    new-instance v1, Lcom/bytedance/gameprotect/GameChannel;

    const/16 v2, 0xa24

    invoke-direct {v1, v2}, Lcom/bytedance/gameprotect/GameChannel;-><init>(I)V

    sput-object v1, Lcom/bytedance/gameprotect/GPPacketChannel;->sInstance:Lcom/bytedance/gameprotect/GPPacketChannel;

    :cond_0
    sget-object v1, Lcom/bytedance/gameprotect/GPPacketChannel;->sInstance:Lcom/bytedance/gameprotect/GPPacketChannel;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public abstract readPacket()[B
.end method

.method public readPacketText()[B
    .locals 2

    invoke-virtual {p0}, Lcom/bytedance/gameprotect/GPPacketChannel;->readPacket()[B

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0xa

    invoke-static {v0, v1}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v0

    return-object v0
.end method

.method public testEchoRequest(I)V
    .locals 0

    invoke-static {p1}, Lcom/bytedance/gameprotect/o;->a(I)V

    return-void
.end method

.method public abstract writePacket([B)I
.end method

.method public writePacketText([B)I
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v0, p1

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    const/16 v0, 0x8

    invoke-static {p1, v0}, Landroid/util/Base64;->decode([BI)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/gameprotect/GPPacketChannel;->writePacket([B)I

    move-result p1

    return p1
.end method
