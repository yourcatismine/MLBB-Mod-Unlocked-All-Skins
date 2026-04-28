.class public Lorg/jcodec/containers/flv/FLVTag$TagHeader;
.super Ljava/lang/Object;
.source "FLVTag.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jcodec/containers/flv/FLVTag;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TagHeader"
.end annotation


# instance fields
.field private codec:Lorg/jcodec/common/Codec;


# direct methods
.method public constructor <init>(Lorg/jcodec/common/Codec;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/jcodec/containers/flv/FLVTag$TagHeader;->codec:Lorg/jcodec/common/Codec;

    return-void
.end method


# virtual methods
.method public getCodec()Lorg/jcodec/common/Codec;
    .locals 1

    iget-object v0, p0, Lorg/jcodec/containers/flv/FLVTag$TagHeader;->codec:Lorg/jcodec/common/Codec;

    return-object v0
.end method
