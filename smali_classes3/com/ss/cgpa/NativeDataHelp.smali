.class public Lcom/ss/cgpa/NativeDataHelp;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native closeDataClientHelp()V
.end method

.method public final native flushCacheMsg()V
.end method

.method public final native freeMsgInfo(J)V
.end method

.method public final native getCgpMsgInfoSizes(J)I
.end method

.method public final native packCgpMsgInfo(JI)[B
.end method

.method public final native procReadCgpMsg(J)Z
.end method

.method public final native setDataClientHelp(Lcom/ss/cgpa/DataClientHelp;)V
.end method

.method public final native stopReport()V
.end method

.method public final native unpackCgpMsgInfo([B)J
.end method
